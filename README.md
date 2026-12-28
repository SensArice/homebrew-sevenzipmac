# homebrew-sevenzipmac

Homebrew tap for **7-Zip Mac** — a SwiftUI file manager for macOS that reproduces the
Windows 7-Zip File Manager, with compression and extraction done by `7zz` built from the
official 7-Zip sources.

## Install

```sh
brew tap sensarice/sevenzipmac
brew install --cask sevenzipmac
```

Requires macOS 13+ on Apple Silicon (the current build is arm64 only).

## First launch

The app is signed ad-hoc, not with an Apple Developer ID, so Gatekeeper blocks it after
installation. Either open it once from Finder with right-click → Open, or run:

```sh
xattr -dr com.apple.quarantine "/Applications/7-Zip Mac.app"
```

This is a local, explicit approval step; the app is not notarized.

## Uninstall

```sh
brew uninstall --cask --zap sevenzipmac
```

## Links

- Source: https://github.com/SensArice/7z-MacOs
- Releases: https://github.com/SensArice/7z-MacOs/releases

Not affiliated with the 7-Zip project. The UI is this project's own code (MIT); the
`7zip` submodule is Igor Pavlov's 7-Zip source under the GNU LGPL, and its unRAR code is
under the separate unRAR license.
