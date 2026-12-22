class MacosSpaceRestore < Formula
  desc "Restore window layouts across macOS desktops"
  homepage "https://github.com/purneshgali/macos-space-restore"
  url "https://github.com/purneshgali/macos-space-restore/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "4fdc6ad7ff1d0592cc941bc05b5b47c84bfb7fd7325f3a1208fdbc8a7fedc252"
  license "MIT"

  depends_on :macos

  def install
    system "./scripts/build.sh"
    libexec.install ".build"
    (libexec/"scripts").install Dir["scripts/setup.sh", "scripts/sign.py"]
    (bin/"macos-space-restore").write <<~SH
      #!/bin/sh
      if [ "$1" = preview ]; then
        exec "#{libexec}/.build/Space Restore.app/Contents/MacOS/SpaceRestore" --preview
      fi
      exec "#{libexec}/scripts/setup.sh" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run macos-space-restore preview to count windows without moving them.
      First install: macos-space-restore install
      After upgrading from Homebrew, run macos-space-restore upgrade to
      replace the app in ~/Applications. A running helper will restart.
      From 0.3.0, installation and upgrades reuse a local Keychain identity.
      The first migration may require one more Accessibility approval.
      Separate laptop and external layouts (one active display at a time):
        https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#separate-layouts
      Setup, Accessibility, upgrades and removal:
        https://github.com/purneshgali/macos-space-restore#install-with-homebrew
    EOS
  end

  test do
    system libexec/".build/Space Restore.app/Contents/MacOS/SpaceRestore", "--test"
    usage = shell_output(bin/"macos-space-restore", 2)
    assert_match "Choose install", usage
    assert_match "capture-display", usage
  end
end
