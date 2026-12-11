# Installing and building syncview

Quick install is in the [README](../README.md#install). This page has the details.

## Prebuilt downloads

Every [release](https://github.com/matthewperkins/syncview-rs/releases/latest) is built by GitHub
Actions from the tagged commit (`.github/workflows/release.yml`):

| File | What |
|---|---|
| `syncview-windows-x64-setup.exe` | Windows installer |
| `syncview-windows-x64.zip` | the same `syncview.exe`, no installer |
| `syncview-macos-arm64.zip` | `syncview.app` for Apple-silicon Macs |

### Windows

The installer installs for your user only (no administrator needed) into
`%LOCALAPPDATA%\Programs\syncview`. It adds *syncview* and *syncview demo* to the Start menu, plus a
desktop icon if you tick it. Remove it from Settings → Apps. Running a newer setup updates it in
place.

The build is not code-signed, so Windows shows "Windows protected your PC": click *More info* →
*Run anyway*.

Without the installer: unzip `syncview-windows-x64.zip` anywhere and double-click `syncview.exe`, or
run it from PowerShell (`.\syncview.exe --demo`).

### macOS

After the `curl` install in the README, open syncview from Launchpad, Spotlight or Applications. To
type `syncview` in Terminal, link it onto your PATH once:

```bash
sudo mkdir -p /usr/local/bin && sudo ln -sf /Applications/syncview.app/Contents/MacOS/syncview /usr/local/bin/syncview
```

The app is not signed with an Apple Developer ID. A zip fetched with `curl` isn't quarantined, so it
opens straight away. One downloaded with a browser is refused on first launch. To fix that, run
`xattr -dr com.apple.quarantine /Applications/syncview.app`, or use System Settings → Privacy &
Security → Open Anyway.

## From source

You need Rust 1.89 or newer and a C compiler. The `static-ffmpeg` feature compiles FFmpeg into
syncview, so nothing else is needed, and the program keeps working when system packages change.

```bash
# macOS (once): Apple's compiler tools and Rust
xcode-select --install
brew install rust            # or https://rustup.rs

# Linux x86-64 also needs nasm, e.g.
sudo pacman -S nasm

# then
cargo install --git https://github.com/matthewperkins/syncview-rs --features static-ffmpeg
```

This installs `syncview` into `~/.cargo/bin`; add that to your PATH if your shell doesn't find it.
The first build takes about 5–10 minutes, mostly compiling FFmpeg. To update, run the same command
again. From a checkout, run `cargo install --path . --locked --features static-ffmpeg` or
`cargo build --release` (which gives `target/release/syncview`).

### Adding it to the launcher

- **macOS:** `syncview --install-app` puts the build into `/Applications/syncview.app` (or
  `~/Applications` if `/Applications` isn't writable), with its icon and an ad-hoc signature.
  Spotlight and the Dock then start it. Run it again after each update, because the app keeps its
  own copy of the program.
- **Linux:** `syncview --install-desktop` writes
  `~/.local/share/applications/syncview.desktop`, with the icon. Run it again if the program moves.

### Against the system's FFmpeg

This gives a faster first build, but syncview must be rebuilt whenever the system's FFmpeg changes
major version. Install FFmpeg's libraries and `pkgconf` (`brew install ffmpeg pkgconf`, or
`sudo pacman -S ffmpeg`), then build without `--features static-ffmpeg`.
