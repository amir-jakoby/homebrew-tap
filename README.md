# amir-jakoby/homebrew-tap

Official Homebrew tap for [**Recalld**](https://github.com/amir-jakoby/recalld) — local-first macOS visual & audio memory engine in Pure Swift 6.4.

## Install Recalld

```bash
brew install --cask amir-jakoby/tap/recalld
```

Or tap first:

```bash
brew tap amir-jakoby/tap
brew install --cask recalld
```

This installs the Apple Developer ID signed & notarized `/Applications/Recalld.app` and links the `recalld` CLI & stdio MCP server onto your `PATH`.

## Upgrade

```bash
brew upgrade --cask recalld
```

## Uninstall

```bash
brew uninstall --cask recalld
# To also delete your local archive, preferences, and caches:
brew uninstall --zap --cask recalld
```
