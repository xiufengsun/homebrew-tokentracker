# homebrew-tokentracker

Homebrew tap for [TokenTracker](https://github.com/xiufengsun/TokenTracker) — a local-first AI token usage tracker for Claude Code, Codex, Cursor, Gemini, and other AI CLIs.

## Install

```bash
# macOS menu bar app (DMG)
brew install --cask xiufengsun/tokentracker/tokentracker

# CLI only
brew install xiufengsun/tokentracker/tokentracker
```

## Upgrade

```bash
brew upgrade --cask xiufengsun/tokentracker/tokentracker
brew upgrade xiufengsun/tokentracker/tokentracker
```

If TokenTracker is running, Homebrew asks it to quit before upgrading the macOS app and reopens it after a successful upgrade. A closed app stays closed. Pass `--no-quit` to leave it running and restart it yourself later.

Homebrew reads the quit instructions from the installed cask. When upgrading from an older cask without `uninstall quit:`, you may need to restart TokenTracker manually one last time.

## Uninstall

```bash
brew uninstall --cask --zap xiufengsun/tokentracker/tokentracker
brew uninstall xiufengsun/tokentracker/tokentracker
```

## Automatic updates

This tap is updated automatically by [`.github/workflows/auto-update.yml`](.github/workflows/auto-update.yml):

- Polls GitHub Releases and npm registry **hourly** for new versions
- Can also be triggered instantly via `repository_dispatch` from the main [TokenTracker](https://github.com/xiufengsun/TokenTracker) repo's release workflows
- Bumps `version` + `sha256` in `Casks/tokentracker.rb` and `Formula/tokentracker.rb` automatically

No manual PR required on every release.
