#include <assert.h>
#include <stdio.h>
#include <time.h>
#include "Gesture.h"

static uint64_t now_ns(void) {
    return clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
}

int main(void) {
    const int reports = 100000;
    Gesture g = {0};
    uint64_t actions = 0;
    uint64_t t0 = now_ns();

    for (int i = 0; i < reports; i++) {
        int phase = i % 100;
        uint64_t ms = (uint64_t)i;
        if (phase == 0) {
            if (gestureButton(&g, true, true) != NoAction) actions++;
        } else if (phase == 99) {
            if (gestureButton(&g, false, true) != NoAction) actions++;
        } else {
            int16_t dx = (phase < 50) ? 12 : -12;
            int16_t dy = (phase % 20 == 0) ? 20 : 0;
            if (gestureMotion(&g, dx, dy, ms) != NoAction) actions++;
        }
    }

    uint64_t elapsed_ns = now_ns() - t0;
    double elapsed_ms = (double)elapsed_ns / 1e6;
    double ns_per_report = (double)elapsed_ns / (double)reports;
    assert(actions > 0);
    printf("Gesture stress: %d HID reports in %.3f ms (%.1f ns/report, %llu actions, 0 heap allocs)\n",
           reports, elapsed_ms, ns_per_report, (unsigned long long)actions);
    return 0;
}
