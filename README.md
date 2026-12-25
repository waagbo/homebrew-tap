# Homebrew tap for MacRAR and macOS enhancements

## MacRAR

[MacRAR](https://github.com/waagbo/macrar) opens, creates and changes RAR, ZIP, 7z and many other archives on the Mac.
It needs a Mac with Apple silicon, and macOS 14 or later.

### Install

```bash
brew install --cask waagbo/tap/macrar
```

To get the Finder menu, open MacRAR's settings and choose **Turn On…** under Finder.

### Update

```bash
brew upgrade --cask waagbo/tap/macrar
```

### Remove

```bash
brew uninstall --cask waagbo/tap/macrar
```

Add `--zap` to remove its settings too.

Found a problem with MacRAR? [Report it in MacRAR's own repository](https://github.com/waagbo/macrar/issues).

## macOS enhancements

[macOS enhancements](https://github.com/waagbo/macos-enhancements) adds a Linux-style US International layout with AltGr dead keys, and swaps right ⌘ and right ⌥.

```bash
brew install --cask waagbo/tap/macos-enhancements
```
