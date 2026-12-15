cask "claude-cook" do
  version "0.1.5"
  sha256 "f664d2dee464ac8deb69a7aab60e3dc5b465f028fdcc431bb5f75c2a6eadf8fe"

  url "https://github.com/perkzen/claude-cook/releases/download/v#{version}/Claude-Cook-#{version}.dmg"
  name "Claude Cook"
  desc "Menu bar switch to keep a MacBook awake with the lid closed"
  homepage "https://github.com/perkzen/claude-cook"

  depends_on macos: :tahoe

  app "Claude Cook.app"

  caveats <<~EOS
    This build is ad hoc signed and not notarized. macOS may block the first launch.
    Turn off the main switch before uninstalling. Quitting leaves the setting active.
  EOS
end
