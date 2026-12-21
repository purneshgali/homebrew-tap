class MacosSpaceRestore < Formula
  desc "Restore window layouts across macOS desktops"
  homepage "https://github.com/purneshgali/macos-space-restore"
  url "https://github.com/purneshgali/macos-space-restore/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "50638f5bff321df4c26d3f821cb8626a503e4a2f2b245f9545c9d0c3373f43f3"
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
      Setup, Accessibility, upgrades and removal:
        https://github.com/purneshgali/macos-space-restore#install-with-homebrew
    EOS
  end

  test do
    system libexec/".build/Space Restore.app/Contents/MacOS/SpaceRestore", "--test"
    assert_match "Choose install", shell_output(bin/"macos-space-restore", 2)
  end
end
