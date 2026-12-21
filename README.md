# Purnesh’s Homebrew tap

## macOS Space Restore

```sh
brew install purneshgali/tap/macos-space-restore
macos-space-restore preview
```

Homebrew builds from source. Preview counts windows without moving them.
[Finish setup or remove the helper](https://github.com/purneshgali/macos-space-restore#install-with-homebrew).

## Upgrade

```sh
brew upgrade macos-space-restore && macos-space-restore upgrade
```

The second command updates the app in `~/Applications` and restarts it if running. It keeps your layout and login settings. From 0.3.0, installs and upgrades reuse a signing key in your login Keychain. The first migration may require one more Accessibility approval.
