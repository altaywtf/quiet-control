# Preview and diagnostics

Quit Quiet Control before using either option.

## Preview without headphones

```sh
open 'dist/Quiet Control.app' --args --demo
```

Demo mode uses sample devices, keeps aliases in memory, and disables headphone
commands.

![Local alias editor](screenshots/local-alias.png)

## Inspect a connected headset

Connect exactly one Bose headset, a QC35 II. Read-only inspection omits
device names, addresses and serial numbers.

```sh
'dist/Quiet Control.app/Contents/MacOS/QuietControl' --inspect-protocol
```

Exit 0: completed, even with optional queries rejected. Exit 1: stopped.
Avoid combining flags: inspection precedes `--demo` and contacts hardware.

## Protocol

Bose Connect 25.2 has no supported write path for peer names. One authorized SET_GET probe of peer info on firmware 4.8.1
returned error 5 (unsupported operator). That rules out the tested path, not
every undocumented setter. Wire formats live in
[Protocol.swift](../Sources/QuietCore/Protocol.swift).

## Credits

- [based-connect](https://github.com/Denton-L/based-connect/blob/ef66145bf4739ec96c1a6959f63146d12ba87e4c/based.c)
  (GPL-3.0): wire-protocol reference. Quiet Control implements the messages independently.
- [bose-macos-utility](https://github.com/lukasz-zet/bose-macos-utility/blob/a4c919f0cfce739f7408d1def190171218df0a6f/bose-macos-utility/bose-macos-utility/AppDelegate.swift)
  (MIT): macOS RFCOMM service discovery.
- Research sources: [iclemens/bose](https://github.com/iclemens/bose/blob/fed1311fc84aa53e59053abfc001e5fedade2ef7/wireshark/bose.lua),
  [aaronsb/bosectl](https://github.com/aaronsb/bosectl/blob/c46a1f607ee717b958dd9f880f7dbb2344b2f543/NOTES.md),
  and Bose Connect packet definitions. No APK or decompiled source is included.
