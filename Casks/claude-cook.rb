cask "claude-cook" do
  version "0.1.4"
  sha256 "dcaccdf97f55e9b56a8b86c763a75bfffe4b81e40e8a096aa663cce027e705cf"

  url "https://github.com/perkzen/claude-cook/releases/download/v#{version}/Claude-Cook-#{version}.dmg"
  name "Claude Cook"
  desc "Menu bar switch to keep a MacBook awake with the lid closed"
  homepage "https://github.com/perkzen/claude-cook"

  depends_on macos: ">= :tahoe"

  app "Claude Cook.app"

  caveats <<~EOS
    This build is ad hoc signed and not notarized. macOS may block the first launch.
    Turn off the main switch before uninstalling. Quitting leaves the setting active.
  EOS
end
