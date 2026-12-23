class MacosSpaceRestore < Formula
  desc "Restore window layouts across macOS desktops"
  homepage "https://github.com/purneshgali/macos-space-restore"
  url "https://github.com/purneshgali/macos-space-restore/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "71978ab587f8637c78de1bdb961539f921077081980618da599d483a14e579c8"
  license "MIT"

  depends_on :macos

  def install
    system "./scripts/build.sh"
    libexec.install ".build"
    (libexec/"scripts").install "scripts/setup.sh", "scripts/sign.py", "scripts/raycast"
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
      Pin individual Chrome or Brave windows to desktops:
        https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#browser-pins
      Optional Raycast scripts are in #{opt_prefix}/libexec/scripts/raycast
        https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#optional-raycast-shortcuts
      Setup, Accessibility, upgrades and removal:
        https://github.com/purneshgali/macos-space-restore#install-with-homebrew
    EOS
  end

  test do
    system libexec/".build/Space Restore.app/Contents/MacOS/SpaceRestore", "--test"
    usage = shell_output(bin/"macos-space-restore", 2)
    assert_match "Choose install", usage
    assert_match "capture-display", usage
    assert_match "pin, unpin, pins, forget-pin", usage
    %w[check restore toggle pin unpin pins].each do |action|
      script = libexec/"scripts/raycast/space-#{action}.sh"
      assert_predicate script, :executable?
      system "/bin/zsh", "-n", script
    end
  end
end
