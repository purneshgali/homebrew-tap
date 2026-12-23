# Purnesh’s Homebrew tap

## macOS Space Restore

```sh
brew install purneshgali/tap/macos-space-restore
macos-space-restore preview
```

Homebrew builds from source. Preview counts windows without moving them.
[Finish setup or remove the helper](https://github.com/purneshgali/macos-space-restore#install-with-homebrew).

## Separate laptop and external layouts

Ask your agent to [set up separate layouts](https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#separate-layouts). Keep the original layout as the default. With the helper stopped and only the target screen active, arrange your windows and run `macos-space-restore capture-display`. Run `macos-space-restore check` and resume the helper if it was running. All external monitors share one layout.

## Optional Raycast shortcuts

If Raycast is installed, your agent will offer to [set up six shortcuts](https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#optional-raycast-shortcuts). Homebrew includes the scripts in `$(brew --prefix macos-space-restore)/libexec/scripts/raycast`. You choose whether to enable them.

Ask your agent to [pin individual Chrome or Brave windows](https://github.com/purneshgali/macos-space-restore/blob/main/SETUP-FOR-AGENTS.md#browser-pins) with or without Raycast. With the suggested shortcuts, focus a regular, unnamed window on its intended desktop. Press **⌃⌥⌘W** to pin it, **⌃⌥⌘U** to unpin it or **⌃⌥⌘L** to list pins.

## Upgrade

```sh
brew upgrade macos-space-restore && macos-space-restore upgrade
```

The second command updates the app in `~/Applications` and restarts it if running. It keeps your layout and login settings. From 0.3.0, installs and upgrades reuse a signing key in your login Keychain. The first migration may require one more Accessibility approval.
