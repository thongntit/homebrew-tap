# Homebrew tap

The tap checks GitHub Releases every six hours for package updates.

## hc-tui

Install the Apple Silicon release of [hc-tui](https://github.com/thongntit/herdr-core-tui).

```sh
brew install thongntit/tap/hc-tui
```

The formula also provides `herdrc` as a compatibility command. Run either command with the Core that Herdr Desktop already runs or a separately installed `hc`.

If Homebrew asks you to trust the renamed formula, run `brew trust --formula thongntit/tap/hc-tui`.

```sh
brew upgrade thongntit/tap/hc-tui
```

For an existing `herdrc` install, migrate to the renamed formula and upgrade.

```sh
brew update
brew migrate thongntit/tap/herdrc
brew upgrade thongntit/tap/hc-tui
```

## Alerto

Install [Alerto](https://github.com/thongntit/alerto) on Apple Silicon with macOS 15.6 or later.

```sh
brew install --cask thongntit/tap/alerto
```

Alerto uses its built-in updater.

The Alerto 2.5.0 app is ad hoc signed. Gatekeeper rejects this release before first launch.

## LinkPilot

Install [LinkPilot](https://github.com/thongntit/linkpilot) on Apple Silicon with macOS Sonoma or later. LinkPilot routes links to Chrome profiles.

```sh
brew install --cask thongntit/tap/linkpilot
brew upgrade --cask thongntit/tap/linkpilot
```

LinkPilot releases use an ad hoc signature. Gatekeeper may block the first launch.
