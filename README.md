# Homebrew Tap for Kaleido

Official Homebrew tap for [Kaleido](https://heykaleido.com), a free and open-source assistant at the top of your Mac screen.

## Install

```bash
brew install --cask hey-kaleido/tap/kaleido
```

## Update

```bash
brew upgrade --cask kaleido
```

## Note on macOS Gatekeeper

Kaleido is signed with its own certificate (`Eduardo Gonzalez Gonzalez (heykaleido.com)`) and is not notarized by Apple yet. On first launch, either open System Settings → Privacy & Security → **Open Anyway**, or remove the quarantine flag:

```bash
xattr -dr com.apple.quarantine /Applications/Kaleido.app
```
