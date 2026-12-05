# Spotlight Search.app

A minimal macOS `.app` launcher written in C that opens Spotlight Search by posting a `Cmd+Space` keyboard event via CoreGraphics (`CGEvent`). Because `LSUIElement` is enabled in `Info.plist`, it runs cleanly without showing a Dock icon.

## Structure

- `main.c` — Posts `Cmd+Space` key-down/key-up events and appends a line to a log file.
- `Info.plist` — macOS bundle metadata (`LSUIElement = true`).
- `resources/applet.icns` — Application icon.
- `Makefile` — Compiles the binary, assembles `build/Spotlight Search.app`, and ad-hoc signs it.

## Setup

1. Install Xcode Command Line Tools if needed:
   ```sh
   xcode-select --install
   ```
2. Update the log path in `main.c` by replacing `<put username here>` with your macOS username (or remove the `fopen`/`fprintf`/`fclose` block if you don't want logging).

## Build & Install

```sh
make
```

This outputs `build/Spotlight Search.app`. To install it into `~/Applications`:

```sh
make install
```

> **Note:** On first launch, macOS may ask you to grant Accessibility permission (System Settings → Privacy & Security → Accessibility) so the app can synthesize the `Cmd+Space` shortcut.

## Provenance — source reconstruction (December 5, 2026)

The app was originally built in July 2026, but its source was lost when the
Mac it was written on was formatted. This snapshot is a **reconstruction**:
on December 5, 2026, AGY (Antigravity CLI) decompiled the shipped
`Spotlight Search.app` binary and rebuilt faithful C source from the
disassembly. Every API call, constant, and control-flow branch in `main.c`
matches the binary's `_main`; variable names and comments are inferred,
because the binary carried no debug symbols. At Andrew's direction, the
hardcoded home-directory path in the logging call uses the placeholder
`/Users/<put username here>/…` instead of a real username.

AGY packaged the reconstruction with the bundle's original `Info.plist`
and icon and wrote the `Makefile`; the rebuild was verified on the Mac —
it compiles cleanly with no warnings and the rebuilt app passes
`codesign --verify`.

## Excluded from this snapshot

- `build/` — build output (the compiled binary and assembled `.app`).
- `resources/applet.icns` — the app icon is a binary file this text
  snapshot can't carry; it remains in the project folder on the Mac,
  and the `Makefile` expects it at that path when rebuilding.
