// Standalone teaching example: feed monotonic timestamps and synthetic frame events.
#include <cstdint>
#include <iostream>
#include <optional>
#include <stdexcept>

using Millis = std::uint64_t;

enum class Present { succeeded, occluded, failed };
enum class State { waiting_for_first_frame, continuous, gap_limit_exceeded };

struct Report {
    State state;
    Millis open_gap;
    Millis max_gap;
    std::uint64_t successful_present_calls;
    std::uint64_t accepted_frames;
};

class ContinuityMonitor {
    Millis last_observation_;
    Millis last_boundary_;
    Millis limit_;
    Millis longest_closed_gap_ = 0;
    std::uint64_t presents_ = 0;
    std::uint64_t accepted_ = 0;
    std::optional<std::uint64_t> last_accepted_sequence_;

    void check_clock(Millis now) {
        if (now < last_observation_) throw std::invalid_argument("clock regressed");
        last_observation_ = now;
    }

public:
    ContinuityMonitor(Millis started, Millis limit)
        : last_observation_(started), last_boundary_(started), limit_(limit) {
        if (limit == 0) throw std::invalid_argument("limit must be positive");
    }

    void present(Millis now, Present outcome, bool complete, std::uint64_t sequence) {
        check_clock(now);
        if (outcome != Present::succeeded) return;
        ++presents_;
        if (!complete ||
            (last_accepted_sequence_ && sequence <= *last_accepted_sequence_)) return;

        const Millis closed_gap = now - last_boundary_;
        if (closed_gap > longest_closed_gap_) longest_closed_gap_ = closed_gap;
        last_boundary_ = now;
        last_accepted_sequence_ = sequence;
        ++accepted_;
    }

    Report inspect(Millis now) {
        check_clock(now);
        const Millis open_gap = now - last_boundary_;
        const Millis max_gap =
            open_gap > longest_closed_gap_ ? open_gap : longest_closed_gap_;
        const State state = max_gap > limit_ ? State::gap_limit_exceeded
            : accepted_ == 0 ? State::waiting_for_first_frame
                             : State::continuous;
        return {state, open_gap, max_gap, presents_, accepted_};
    }
};

static void expect(bool ok, const char* message) {
    if (!ok) throw std::runtime_error(message);
}

int main() {
    ContinuityMonitor run(100, 50);
    expect(run.inspect(120).state == State::waiting_for_first_frame, "startup");
    run.present(125, Present::succeeded, true, 1);
    expect(run.inspect(125).state == State::continuous, "first eligible frame");
    run.present(140, Present::succeeded, false, 2);
    run.present(155, Present::occluded, true, 3);
    run.present(160, Present::failed, true, 3);
    run.present(165, Present::succeeded, true, 1);
    const Report at_limit = run.inspect(175);
    expect(at_limit.state == State::continuous && at_limit.open_gap == 50,
           "gap exactly at limit is allowed");
    expect(at_limit.successful_present_calls == 3 && at_limit.accepted_frames == 1,
           "incomplete and duplicate frames do not hide the gap");
    expect(run.inspect(176).state == State::gap_limit_exceeded,
           "polling detects a gap even without another Present");
    run.present(180, Present::succeeded, true, 4);
    const Report recovered = run.inspect(180);
    expect(recovered.open_gap == 0 && recovered.max_gap == 55 &&
               recovered.state == State::gap_limit_exceeded,
           "resuming rendering does not erase the run's failure");
    ContinuityMonitor startup_gap(0, 20);
    startup_gap.present(25, Present::succeeded, true, 1);
    expect(startup_gap.inspect(26).max_gap == 25, "retain a late first frame");
    bool rejected_clock = false;
    try { run.inspect(179); }
    catch (const std::invalid_argument&) { rejected_clock = true; }
    expect(rejected_clock, "reject a non-monotonic clock");
    std::cout << "rendering-continuity: all 8 checks passed\n";
}
