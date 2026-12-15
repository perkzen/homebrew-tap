# Perkzen Homebrew tap

[Claude Cook](https://github.com/perkzen/claude-cook) is a macOS menu bar app that keeps your MacBook awake with the lid closed.

### Homebrew formula (build from source)

The formula runs [the local Swift build script](https://github.com/perkzen/claude-cook/blob/main/Scripts/build-local.sh). It does not require XcodeGen. Standalone Command Line Tools 26.6 worked in testing. With the 27.3 tools, use full Xcode for the SwiftUI macros.

Homebrew checks developer tools before running any source build. On macOS 27 it requires Command Line Tools 27 and, if installed, Xcode 27 or later. If Homebrew rejects older tools, you can [run the script directly](https://github.com/perkzen/claude-cook#build-from-source-with-apple-command-line-tools).

```sh
brew install --formula perkzen/tap/claude-cook
claude-cook
```

Quit any existing copy before switching installations. The app lives inside Homebrew. It leaves Applications untouched.

To upgrade, quit the app and run `brew upgrade --formula perkzen/tap/claude-cook`, then run `claude-cook` again.

Before uninstalling, turn off the main switch, disable **Launch at login** and quit. Then run `brew uninstall --formula claude-cook`. If you no longer use this tap, run `brew untap perkzen/tap`. See the [permission instructions](https://github.com/perkzen/claude-cook#permission) to remove the optional administrator rule.

### Homebrew cask (no Xcode required)

On macOS 26 or later, install the prebuilt app into Applications with [Homebrew](https://brew.sh).

```sh
brew install --cask perkzen/tap/claude-cook
open -a "Claude Cook"
```

This installs the same ad hoc signed, unnotarized app as the DMG. macOS may block the first launch. Choose one installation method to avoid duplicate copies.

Quit the app before updating with `brew upgrade --cask perkzen/tap/claude-cook`. To remove it, turn off the main switch and **Launch at login**, quit, then run `brew uninstall --cask claude-cook`.
