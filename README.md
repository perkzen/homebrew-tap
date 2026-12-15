# Perkzen Homebrew tap

[Claude Cook](https://github.com/perkzen/claude-cook) is a macOS menu bar app that keeps your MacBook awake with the lid closed.

Install and open it on macOS 26 or later with full Xcode 26 or later installed and selected. Homebrew installs XcodeGen and builds the app from the tagged source.

```sh
brew install perkzen/tap/claude-cook
claude-cook
```

Quit any existing copy before switching installations. The app lives inside Homebrew. It leaves Applications untouched.

To upgrade, quit the app and run `brew upgrade perkzen/tap/claude-cook`, then run `claude-cook` again.

Before uninstalling, switch off **Let Claude cook**, disable **Launch at login** and quit. Then run `brew uninstall claude-cook`. If you no longer use this tap, run `brew untap perkzen/tap`. See the [permission instructions](https://github.com/perkzen/claude-cook#permission) to remove the optional administrator rule.
