cask "claude-cook" do
  version "0.1.6"
  sha256 "57a74a8d5864a511c4c0be5699d83f84d800cef3e42b67393c78fd46a13db56c"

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
