<p align="center">
  <img src="assets/banner.webp" width="100%" alt="" />
</p>

<h1 align="center">Quiet Control</h1>

<p align="center">
  A Mac prototype for managing devices paired with your Bose QC35 II headphones.
  <br />
  <a href="#build-and-run"><b>Build&nbsp;and&nbsp;run</b></a> ·&nbsp;<a href="docs/diagnostics.md#preview-without-headphones">Try&nbsp;without&nbsp;headphones</a> ·&nbsp;<a href="#device-controls">Device&nbsp;controls</a>
</p>

![Saved devices](docs/screenshots/saved-devices.png)

## Build and run

You need macOS 14 or later and Swift 6 from Xcode or Command Line Tools.

```sh
git clone https://github.com/altaywtf/quiet-control.git
cd quiet-control
sh scripts/verify.sh
open 'dist/Quiet Control.app'
```

1. Open **System Settings → Bluetooth** and connect your headphones.
2. In Quiet Control, **Scan** if needed, select the headphones and choose **Read headphones**.
3. Allow Bluetooth access if prompted.

The build script signs the app ad hoc. The app isn’t notarized.
It uses no third-party packages and collects no telemetry.

## Device controls

| Action | Hardware testing |
| --- | --- |
| Read paired devices, rename the headphones or forget a device | Tested on QC35 II |
| Connect or disconnect a device | Awaiting verification |

Quiet Control prevents you from disconnecting or forgetting the current Mac.
Device aliases stay on this Mac. They don’t change the names the headphones announce.
Unsure an action worked? **Refresh** before retrying. If disconnected,
reconnect and choose **Read headphones**.

[Diagnostics and protocol notes](docs/diagnostics.md) · [Credits](docs/diagnostics.md#credits)

[MIT](LICENSE) · Unaffiliated with Bose.
