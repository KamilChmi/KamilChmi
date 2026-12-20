# GPU admission and frame-continuity examples

These are original, standalone teaching examples. They do not use WIZZARD4S code, assets, production configuration, Windows drivers, or a D3D12 device.

- **gpu-cache-admission.cpp** separates a soft trim target from effective simulated hard allowances and distinguishes a recording pin from a submitted GPU reference. A denied admission does not partially evict the cache. I count synthetic charges, not measured VRAM, and assume one GPU queue, one recording pin per resource, and serial cache operations. A real allocator must obtain budgets from the platform, handle allocation failure, and synchronize retirement on every queue that used the resource.
- **rendering-continuity.cpp** separates successful presentation calls from complete, newly sequenced frames that qualify for the scenario. It records both completed and ongoing gaps, including the first-frame wait; a resumed frame cannot erase an earlier failure. I treat the timestamp, eligibility flag, and frame sequence as already instrumented inputs. This is a continuous-phase monitor, not a frame-rate benchmark; a harness must explicitly handle pauses and window-state changes.

Run from the sample directory:

```sh
for sample in gpu-cache-admission rendering-continuity; do
  g++ -std=c++17 -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion -Werror \
      -O2 "$sample.cpp" -o "$sample"
  "./$sample" || exit 1
done
```

The demonstrations use checks that remain active in optimized builds.
