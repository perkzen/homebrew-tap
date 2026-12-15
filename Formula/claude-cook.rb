class ClaudeCook < Formula
  desc "Keep a MacBook awake with the lid closed from the menu bar"
  homepage "https://github.com/perkzen/claude-cook"
  url "https://github.com/perkzen/claude-cook/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "83e09b1b98d05dba0977df5fec8bc56fa3e1b47d3aa7fc83974f3dff52b0a67e"

  depends_on macos: :tahoe

  def install
    system "./Scripts/build-local.sh", "--homebrew"
    libexec.install "build/Local/Claude Cook.app"
    bin.mkpath
    launcher = bin/"claude-cook"
    launcher.write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Claude Cook.app"
    SH
    launcher.chmod 0755
  end

  def caveats
    <<~EOS
      Run claude-cook to open the menu bar app. Quit any other copy first.
      Turn off the main switch before uninstalling. Quitting leaves the setting active.
    EOS
  end

  test do
    app = libexec/"Claude Cook.app"
    assert_path_exists app/"Contents/MacOS/Claude Cook"
    plist = app/"Contents/Info.plist"
    assert_equal version.to_s, shell_output("plutil -extract CFBundleShortVersionString raw '#{plist}'").strip
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
