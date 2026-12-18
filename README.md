# MX Gesture

<img src="Assets/AppIcon.png" width="160" alt="MX Gesture app icon">

A native macOS background app for the Logitech MX Master 3 and 3S. Map thumb gestures and reverse the main scroll wheel over Bluetooth, Unifying or Bolt. No polling, network access or helper app.

<img src="docs/settings.png" width="440" alt="MX Gesture settings window">

**We encourage AI-assisted contributions and pull requests written by coding agents.** Try a gesture test, a receiver fix or a setup tip. The gesture tests (`make test`) work without a mouse. For hardware checks, include the model and connection type in your PR.

## Gestures

| Thumb button | Action |
| --- | --- |
| Tap or swipe down | Mission Control |
| Swipe up | App Exposé |
| Swipe left | Control–Option–Command–C |
| Swipe right | Control–Option–Command–M |

Hold the button to chain swipes. Change direction immediately or pause briefly to repeat a swipe. Bind the two letter shortcuts in macOS.

## Setup

Requires macOS 13 or later. [Download a release](https://github.com/schneidermayer/mx-keys-fast/releases/latest) or build with the Xcode Command Line Tools.

Ad hoc builds can lose shortcut permissions after each rebuild. If you have a signing certificate, run `git config --local mxgesture.signIdentity "Developer ID Application: Your Name (TEAMID)"` before building. The installer checks that updates preserve the installed app’s signing requirement.

```sh
make test install
```

1. Move MX Gesture to Applications. Quit Logitech Options+ and its background agent.
2. Grant **Input Monitoring** for mouse reports and **Accessibility** for shortcuts. Relaunch after changing Input Monitoring.
3. Reopen MX Gesture to change **Open at Login** or **Reverse Vertical Scrolling**. Closing settings leaves remapping active. Wheel direction persists across reconnects and leaves the trackpad and thumb wheel unchanged.

## Performance

Event-driven IOKit HID++ listener with zero polling, no network access, and no background helper agent. Measured on an Apple M3 Max (reproduce HID stress with `make stress`):

| Metric | MX Gesture (`mx-keys-fast`) | Notes |
| --- | --- | --- |
| Memory footprint (idle) | **9.4 MiB** (1 process) | `footprint` physical footprint |
| CPU / GPU (idle) | **0.0% CPU · 0 ms GPU** | Event-driven HID callback, no window open |
| HID stress (100,000 reports) | **0.52 ms** (**5.2 ns/report**) | `make stress`, 2,000 gesture actions, **0 heap allocations** |
| Startup | **94 ms** | Launch to active background HID listener |
| Disk space (app bundle) | **0.7 MiB** (716 KiB) | `du -sk` on `MX Gesture.app` |

![MX Gesture footprint, startup, and disk usage](docs/performance.svg)

## Troubleshooting

Select the receiver’s Easy-Switch channel on the mouse, then click **Rescan Devices**. This keeps pairings intact. Use Logitech’s pairing utility for new pairings. If you force-quit the app, power-cycle the mouse to restore its native button.

## Protocol references

[Solaar](https://github.com/pwr-Solaar/Solaar) covers HID++ and receivers, [Upright](https://github.com/dpdev69/upright) covers macOS HID and gestures, and [OpenLogi](https://github.com/AprilNEA/OpenLogi) covers HiResWheel.

Independent project. [MIT license](LICENSE).
