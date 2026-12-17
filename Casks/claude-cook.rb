cask "claude-cook" do
  version "0.1.7"
  sha256 "81da3f5fd8edd4c6d4e6d55147fcd68b37bcf7107499081d89c30f3caf996ab7"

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
