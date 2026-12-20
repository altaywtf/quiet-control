<p align="center">
  <img src="assets/banner.png" width="100%" alt="" />
</p>

<h1 align="center">Quiet Control</h1>

<p align="center">
  Manage devices paired with your Bose QC35 II headphones from a Mac.
  <br />
  <a href="#build-and-run"><b>Build and run</b></a> · <a href="#device-controls">Device controls</a>
</p>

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

| Action | Hardware testing |
| --- | --- |
| Read paired devices, rename the headphones or forget a device | Tested on QC35 II |
| Connect or disconnect a device | Awaiting verification |

Quiet Control prevents you from disconnecting or forgetting the current Mac.
Device aliases stay on this Mac. They don’t change the names the headphones announce.
If you’re unsure whether an action worked, choose **Refresh** before trying again.

[Try the demo](docs/diagnostics.md#preview-without-headphones) · [Diagnostics and protocol notes](docs/diagnostics.md) · [Credits](docs/diagnostics.md#credits)

[MIT](LICENSE) · Unaffiliated with Bose.
