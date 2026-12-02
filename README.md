# rempairamore/homebrew-tap

Homebrew tap for:

- [OpenFortiMac](https://github.com/rempairamore/OpenFortiMac), a macOS menu bar app for openfortivpn
- [MDMAc](https://github.com/rempairamore/MDMAc), a lightweight native Markdown viewer for macOS with Quick Look previews

## Install

```bash
brew install --cask rempairamore/tap/openfortimac
brew install --cask rempairamore/tap/mdmac
```

openfortivpn is installed automatically as a dependency of OpenFortiMac.

## Update

```bash
brew upgrade --cask rempairamore/tap/openfortimac
brew upgrade --cask rempairamore/tap/mdmac
```

## Releasing a new version

Releases are automated by the Release workflow of each app ([OpenFortiMac](https://github.com/rempairamore/OpenFortiMac/blob/main/.github/workflows/release.yml), [MDMAc](https://github.com/rempairamore/MDMAc/blob/main/.github/workflows/release.yml)). When a new version reaches the app's `main` branch, the workflow publishes the release, then opens and merges a pull request here that updates `version` and `sha256` in `Casks/<app>.rb`. The cask is checked with `brew style` and `brew audit --cask --strict --online` before the pull request is opened.

Manual fallback (only if the workflow cannot update the tap): copy the SHA-256 from the release notes into `Casks/<app>.rb` together with the new `version`, run the two checks above and push.
