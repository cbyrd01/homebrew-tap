# Homebrew tap for Glifftop

[Glifftop](https://github.com/cbyrd01/glifftop) is an unofficial native Mac client for
[Gliff](https://github.com/omacom/gliff), the remote desktop for Hyprland and Omarchy. Not
affiliated with Gliff.

```sh
brew install --cask cbyrd01/tap/glifftop
```

Installing by this full name trusts only this cask, as Homebrew requires for a tap that isn't
its own ([Tap Trust](https://docs.brew.sh/Tap-Trust)). `brew upgrade --cask glifftop` updates it after a new release. `brew uninstall --cask glifftop`
removes the app; add `--zap` to remove its settings, saved machines and logs too.

The cask installs the disk image from Glifftop's
[GitHub releases](https://github.com/cbyrd01/glifftop/releases), signed with a Developer ID and
notarized by Apple, after checking its SHA-256. It needs a Mac with Apple silicon and macOS 27.
Releases are alpha for now.

Report problems with Glifftop itself in its
[issues](https://github.com/cbyrd01/glifftop/issues).
