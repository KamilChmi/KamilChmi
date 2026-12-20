// Standalone illustration. Not game source. No D3D12 runtime required.
#include <cstdint>
#include <deque>
#include <memory>
#include <stdexcept>
#include <utility>
#include <vector>

struct DemoBuffer { int id; };
class RetirementQueue {
    using Entry = std::pair<std::uint64_t, std::unique_ptr<DemoBuffer>>;
    std::deque<Entry> pending_;
    std::uint64_t last_submitted_ = 0, last_completed_ = 0;
public:
    // Demonstrates a single queue with a monotonically increasing fence.
    void retire(std::uint64_t fence, std::unique_ptr<DemoBuffer>&& buffer) {
        if (!buffer || fence == 0 || fence < last_submitted_ || fence <= last_completed_)
            throw std::invalid_argument("invalid pending fence or buffer");
        pending_.emplace_back(fence, std::move(buffer));
        last_submitted_ = fence;
    }
    std::vector<int> collect(std::uint64_t completed_fence) {
        if (completed_fence < last_completed_)
            throw std::invalid_argument("completed fence moved backwards");
        last_completed_ = completed_fence;
        std::vector<int> released;
        while (!pending_.empty() && pending_.front().first <= completed_fence) {
            released.push_back(pending_.front().second->id);
            pending_.pop_front(); // This relinquishes ownership.
        }
        return released;
    }
};

int main() {
    RetirementQueue q;
    q.retire(4, std::make_unique<DemoBuffer>(DemoBuffer{1}));
    q.retire(4, std::make_unique<DemoBuffer>(DemoBuffer{2}));
    q.retire(7, std::make_unique<DemoBuffer>(DemoBuffer{3}));
    if (!q.collect(3).empty()) return 1; // Never free a live resource.
    if (q.collect(4) != std::vector<int>{1, 2}) return 2;
    if (!q.collect(6).empty()) return 3;
    if (q.collect(7) != std::vector<int>{3}) return 4;
    if (!q.collect(7).empty()) return 5; // No double retirement.
    bool rejected = false;
    try { q.retire(6, std::make_unique<DemoBuffer>(DemoBuffer{4})); }
    catch (const std::invalid_argument&) { rejected = true; }
    if (!rejected) return 6;
    try { q.collect(6); } catch (const std::invalid_argument&) { return 0; }
    return 7;
}
