# Quiet Control

Native macOS QC35 II management prototype in Swift 6, SwiftUI, and IOBluetooth.
Protocol parsing lives in `QuietCore`; UI and transport live in `QuietControl`.
[README.md](README.md) covers the build, protocol findings, and hardware status.

## Verify

`sh scripts/verify.sh` is the gate, locally and in CI. It needs no credentials
or headset; `sh scripts/doctor.sh` checks the toolchain without changing it.
Build output is checkout-local, so give each concurrent task its own checkout.

The gate proves tests and bundle validity. For UI changes, launch the built
app with `--demo` and exercise local alias save and clear. Quit only the app
instance you launched.

## Hardware

Read commands are safe to test against connected QC35 II headphones. Confirm the
target before changing a pairing or the headphone name; other personal pairings
are real devices. Undocumented writes need separate
authorization; never sweep opcodes or probe firmware or debug writes. A
mutation counts as hardware verified once its action and read-back have both
run on the headphones.

Local aliases stay separate from names stored on the headset.

## Delivery

Push directly to `main` after `sh scripts/verify.sh` passes.

## Repository skills

- [Swift concurrency](.agents/skills/swift-concurrency/SKILL.md): Bluetooth callbacks, actor isolation, Sendable, callback-to-async.
- [SwiftUI](.agents/skills/swiftui-expert-skill/SKILL.md): views, state, layout, accessibility.
- [Swift testing](.agents/skills/swift-testing-expert/SKILL.md): Swift Testing structure and async test failures.
