# Perkzen Homebrew tap

[Claude Cook](https://github.com/perkzen/claude-cook) is a macOS menu bar app that keeps your MacBook awake with the lid closed.

### Homebrew cask (no Xcode required)

On macOS 26 or later, install the prebuilt app into Applications with [Homebrew](https://brew.sh).

```sh
brew install --cask perkzen/tap/claude-cook
open -a "Claude Cook"
```

This installs the same ad hoc signed, unnotarized app as the DMG. macOS may block the first launch. Choose one installation method to avoid duplicate copies.

Quit the app before updating with `brew upgrade --cask perkzen/tap/claude-cook`. To remove it, turn off the main switch and **Launch at login**, quit, then run `brew uninstall --cask claude-cook`.

### Homebrew formula (build from source)

Install and open it on macOS 26 or later with full Xcode 26 or later installed and selected. Homebrew installs XcodeGen and builds the app from the tagged source.

```sh
brew install --formula perkzen/tap/claude-cook
claude-cook
```

Quit any existing copy before switching installations. The app lives inside Homebrew. It leaves Applications untouched.

To upgrade, quit the app and run `brew upgrade --formula perkzen/tap/claude-cook`, then run `claude-cook` again.

Before uninstalling, turn off the main switch, disable **Launch at login** and quit. Then run `brew uninstall --formula claude-cook`. If you no longer use this tap, run `brew untap perkzen/tap`. See the [permission instructions](https://github.com/perkzen/claude-cook#permission) to remove the optional administrator rule.
