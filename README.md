# Quiet Control

Manage devices paired with your Bose QC35 II headphones from a Mac.

![Saved devices](docs/screenshots/saved-devices.png)

## Build and run

Requires macOS 14 or later and Swift 6 (Xcode or Command Line Tools).

```sh
git clone https://github.com/altaywtf/quiet-control.git
cd quiet-control
sh scripts/verify.sh
open 'dist/Quiet Control.app'
```

Connect the headphones in System Settings → Bluetooth, then select them in
Quiet Control and choose **Read headphones**. Allow Bluetooth access if asked.
Use **Refresh** to read changes.

The app is signed ad hoc, not notarized. No third-party packages or telemetry.

## Device controls

You can rename the headphones and connect, disconnect or forget other devices.
Quiet Control protects the current Mac from disconnect and forget actions.

Device aliases stay on this Mac. They don’t change the names the headphones announce.

Reads, renaming and forgetting devices have been tested on hardware.
Connect and disconnect still need hardware verification. Refresh before retrying
an action if you’re unsure whether it worked.

[Try the demo](docs/diagnostics.md#preview-without-headphones) · [Diagnostics and protocol notes](docs/diagnostics.md) · [Credits](docs/diagnostics.md#credits)

[MIT](LICENSE) · Unaffiliated with Bose.
