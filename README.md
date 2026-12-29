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

## Optional meeting follow-ups

Run `recalld watch --events transcript_ready --json` to receive local meeting events without transcript text.

The [follow-up guide](https://github.com/amir-jakoby/recalld/blob/main/docs/MEETING_AUTOMATIONS.md) covers the scripts in `/Applications/Recalld.app/Contents/Resources/meeting-followup/`. They are off by default. The optional Claude Code example sends transcript text to your configured provider. Delivering a recap to your own Slack DM requires a separate opt-in.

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
