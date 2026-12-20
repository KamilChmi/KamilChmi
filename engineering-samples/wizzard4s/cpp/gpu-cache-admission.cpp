// Standalone teaching example: simulated cache charges and one GPU queue.
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>

using Bytes = std::uint64_t;
using Fence = std::uint64_t;
using Key = std::uint64_t;
constexpr Bytes MiB = 1024 * 1024;

struct Budget {
    Bytes trim_target;      // Advisory after a successful admission.
    Bytes hard_gpu_allowance;
    Bytes process_cache_allowance; // Headroom expressed as a cache allowance.
    bool unified_memory;
    Bytes shared_allowance; // Considered only for UMA.
};

enum class Admission { admitted, invalid, already_cached, budget_blocked };

class Cache {
    struct Entry {
        Bytes charge;
        Fence last_gpu_use;
        bool recording_pin;
    };
    std::map<Key, Entry> entries_;
    Bytes resident_ = 0;
    Fence completed_ = 0;
    Fence last_submission_ = 0;

    bool evictable(const Entry& entry) const {
        return !entry.recording_pin && entry.last_gpu_use <= completed_;
    }

public:
    Bytes resident_charge() const { return resident_; }
    bool contains(Key key) const { return entries_.count(key) != 0; }

    bool begin_recording_use(Key key) {
        const auto it = entries_.find(key);
        if (it == entries_.end() || it->second.recording_pin) return false;
        it->second.recording_pin = true;
        return true;
    }

    bool cancel_recording_use(Key key) {
        const auto it = entries_.find(key);
        if (it == entries_.end() || !it->second.recording_pin) return false;
        it->second.recording_pin = false;
        return true;
    }

    bool submit_recorded_use(Key key, Fence fence) {
        const auto it = entries_.find(key);
        if (it == entries_.end() || !it->second.recording_pin ||
            fence <= completed_ || fence < last_submission_) return false;
        it->second = {it->second.charge, fence, false};
        last_submission_ = fence;
        return true;
    }

    bool complete_through(Fence fence) {
        if (fence < completed_) return false;
        completed_ = fence;
        return true;
    }

    Admission admit(Key key, Bytes charge, Budget budget) {
        if (charge == 0) return Admission::invalid;
        if (contains(key)) return Admission::already_cached;

        Bytes cap = budget.hard_gpu_allowance;
        if (budget.process_cache_allowance < cap) cap = budget.process_cache_allowance;
        if (budget.unified_memory && budget.shared_allowance < cap)
            cap = budget.shared_allowance;
        if (charge > cap) return Admission::budget_blocked;

        // Compute a plan before changing state. Reserve charge by subtraction
        // rather than adding bytes that could overflow. The stable key order
        // is intentional for the demo; it is not an LRU implementation.
        Bytes planned = resident_;
        const Bytes max_existing = cap - charge;
        const Bytes soft_existing =
            budget.trim_target >= charge ? budget.trim_target - charge : 0;
        std::vector<Key> victims;
        for (const auto& [id, entry] : entries_) {
            if (planned <= max_existing && planned <= soft_existing) break;
            if (evictable(entry)) {
                planned -= entry.charge;
                victims.push_back(id);
            }
        }
        if (planned > max_existing) return Admission::budget_blocked;

        // Allocate the new map node first. Allocation failure cannot leave a
        // partially evicted cache; this model does not allocate actual VRAM.
        entries_.emplace(key, Entry{charge, 0, false});
        for (const Key id : victims) entries_.erase(id);
        resident_ = planned + charge;
        return Admission::admitted;
    }
};

static void expect(bool ok, const char* message) {
    if (!ok) throw std::runtime_error(message);
}

int main() {
    constexpr Budget wide{384 * MiB, 384 * MiB, 384 * MiB, false, 1};
    constexpr Budget pressure{112 * MiB, 384 * MiB, 384 * MiB, false, 1};
    Cache cache;
    expect(cache.admit(1, 150 * MiB, wide) == Admission::admitted, "seed frame");
    expect(cache.begin_recording_use(1), "recording pin");
    expect(cache.admit(2, 20 * MiB, pressure) == Admission::admitted,
           "soft target is not a hard admission limit");
    expect(cache.contains(1) && cache.resident_charge() == 170 * MiB,
           "recorded resource survives above the trim target");
    expect(cache.submit_recorded_use(1, 7), "submit frame");
    constexpr Budget uma{112 * MiB, 384 * MiB, 384 * MiB, true, 140 * MiB};
    expect(cache.admit(3, 10 * MiB, uma) == Admission::budget_blocked,
           "UMA hard allowance rejects unsafe growth");
    expect(cache.contains(1) && cache.contains(2) &&
               cache.resident_charge() == 170 * MiB,
           "failed plan leaves cache untouched");
    expect(cache.complete_through(6), "advance completion");
    expect(cache.admit(3, 10 * MiB, uma) == Admission::budget_blocked,
           "in-flight resource is not evictable");
    expect(cache.complete_through(7), "complete submitting fence");
    expect(cache.admit(3, 10 * MiB, uma) == Admission::admitted &&
               !cache.contains(1) && cache.contains(2) &&
               cache.resident_charge() == 30 * MiB,
           "completed resource retires; other idle entry can remain");
    expect(!cache.complete_through(6), "completion may not regress");
    expect(cache.admit(3, 5, uma) == Admission::already_cached, "duplicate key");
    expect(cache.admit(4, 0, uma) == Admission::invalid, "empty request");
    expect(cache.begin_recording_use(3) && cache.cancel_recording_use(3),
           "cancel releases only the recording pin");
    std::cout << "gpu-cache-admission: all 15 checks passed\n";
}
