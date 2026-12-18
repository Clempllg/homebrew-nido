# homebrew-nido

[Homebrew](https://brew.sh) tap for [Nido](https://github.com/Clempllg/Nido), a macOS app (Apple
Silicon) to discover, download and chat with local LLMs.

## Install

```bash
brew install --cask Clempllg/nido/nido
```

or, in two steps:

```bash
brew tap Clempllg/nido
brew install --cask nido
```

Requires an Apple Silicon Mac running macOS 13 (Ventura) or later.

> Nido is not signed or notarized yet. The cask clears the quarantine flag after installing so
> that macOS opens the app. See the Nido README for details.

## Update and uninstall

```bash
brew upgrade --cask nido
brew uninstall --cask nido          # keep your data
brew uninstall --zap --cask nido    # also remove app data and logs
```

## For maintainers

When a new Nido release is published on GitHub:

```bash
./scripts/update-cask.sh 1.0.1      # sets version and sha256 from the release .dmg
brew audit --cask --new Casks/nido.rb
brew style Casks/nido.rb
git commit -am "nido 1.0.1" && git push
```

The `Tests` workflow runs the same audit on every push and pull request.

## License

The cask files in this repository are available under the MIT license (see `LICENSE`). Nido
itself is licensed as described in its own repository.
