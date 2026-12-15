class ClaudeCook < Formula
  desc "Keep a MacBook awake with the lid closed from the menu bar"
  homepage "https://github.com/perkzen/claude-cook"
  url "https://github.com/perkzen/claude-cook/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "ba37abb10290642960b1cdc9f0a4489b32d0c25576cbb191ff0398c5ffd4d65e"

  depends_on "xcodegen" => :build
  depends_on macos: :tahoe
  depends_on xcode: ["26.0", :build]

  def install
    system "xcodegen", "generate"
    # Homebrew already sandboxes the build. Swift cannot nest a second sandbox for @Observable.
    system "xcodebuild", "-project", "ClaudeCook.xcodeproj", "-scheme", "ClaudeCook",
                         "-configuration", "Release", "-destination", "platform=macOS",
                         "-derivedDataPath", "build",
                         "OTHER_SWIFT_FLAGS=$(inherited) -Xfrontend -disable-sandbox", "build"
    libexec.install "build/Build/Products/Release/Claude Cook.app"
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
      Turn off Let Claude cook before uninstalling. Quitting leaves the setting active.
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
