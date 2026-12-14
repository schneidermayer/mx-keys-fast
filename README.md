# MX Gesture

<img src="Assets/AppIcon.png" width="160" alt="MX Gesture app icon">

A native macOS background app for the Logitech MX Master 3 and 3S. Map thumb gestures and reverse the main scroll wheel over Bluetooth, Unifying or Bolt. No polling, network access or helper app.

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

Requires macOS 13 or later. [Download a release](https://github.com/schneidermayer/mx-keys-lite/releases/latest) or build with the Xcode Command Line Tools.

```sh
make test app
open "build/MX Gesture.app"
```

1. Move MX Gesture to Applications. Quit Logitech Options+ and its background agent.
2. Grant **Input Monitoring** for mouse reports and **Accessibility** for shortcuts. Relaunch after changing Input Monitoring.
3. Reopen MX Gesture to change **Open at Login** or **Reverse Vertical Scrolling**. Closing settings leaves remapping active. Wheel direction persists across reconnects and leaves the trackpad and thumb wheel unchanged.

## Troubleshooting

Select the receiver’s Easy-Switch channel on the mouse, then click **Rescan Devices**. This keeps pairings intact. Use Logitech’s pairing utility for new pairings. If you force-quit the app, power-cycle the mouse to restore its native button.

## Protocol references

[Solaar](https://github.com/pwr-Solaar/Solaar) covers HID++ and receivers, [Upright](https://github.com/dpdev69/upright) covers macOS HID and gestures, and [OpenLogi](https://github.com/AprilNEA/OpenLogi) covers HiResWheel.

Independent project. [MIT license](LICENSE).
