# Quiet Control

Keep parsing in `QuietCore`, SwiftUI and IOBluetooth in `QuietControl`.
See [hardware status](README.md#device-controls) and [protocol findings](docs/diagnostics.md#protocol).

## Verify

`sh scripts/verify.sh` tests and validates the bundle locally and in CI
without credentials or headphones. `sh scripts/doctor.sh` checks the toolchain
without changes. Concurrent builds need separate checkouts to avoid output collisions.

For UI changes, [run `--demo`](docs/diagnostics.md#preview-without-headphones).
Save and clear a local alias without changing headset names.
Quit only the instance you launched.

## Hardware

Read commands are safe to test against connected QC35 II headphones. Confirm the
target before changing a pairing or the headphone name; other personal pairings
are real devices. Undocumented writes need separate
authorization; never sweep opcodes or probe firmware or debug writes. A
mutation counts as hardware verified once its action and read-back have both
run on the headphones.

## Delivery

Push directly to `main` after `sh scripts/verify.sh` passes.
