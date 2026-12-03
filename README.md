# Lumzel Homebrew Tap

Official Homebrew Tap for [Lumzel](https://lumzel.app/) — a local-first visual agent workbench.

## Requirements

- macOS 14 (Sonoma) or later
- Apple Silicon (`arm64`) or Intel (`x86_64`)

## Install

```bash
brew install --cask lumzel/tap/lumzel
```

Or tap first, then install:

```bash
brew tap lumzel/tap
brew install --cask lumzel
```

## Upgrade

Lumzel includes built-in auto-updates, or you can upgrade via Homebrew:

```bash
brew upgrade --cask lumzel
```

## Uninstall

Remove the app:

```bash
brew uninstall --cask lumzel
```

Remove the app along with local configuration, caches, and application data:

```bash
brew uninstall --cask --zap lumzel
```

## Maintenance

`Casks/lumzel.rb` is automatically updated on every stable macOS release by the Lumzel release workflow.
