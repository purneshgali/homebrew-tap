class MacosSpaceRestore < Formula
  desc "Restore window layouts across macOS desktops"
  homepage "https://github.com/purneshgali/macos-space-restore"
  url "https://github.com/purneshgali/macos-space-restore/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f4810ec2d5a17da036159c03fef957752a4632762937dce30ad5d4242bb8fd79"
  license "MIT"

  depends_on :macos

  def install
    system "./scripts/build.sh"
    libexec.install ".build", "scripts"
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
      Run macos-space-restore install to copy the app to ~/Applications.
      Setup, Accessibility, upgrades and removal:
        https://github.com/purneshgali/macos-space-restore#install-with-homebrew
    EOS
  end

  test do
    system libexec/".build/Space Restore.app/Contents/MacOS/SpaceRestore", "--test"
    assert_match "Choose install", shell_output(bin/"macos-space-restore", 2)
  end
end
