# Heist Homebrew tap

Homebrew formulae for [Heist](https://github.com/heist-security/heist-go).

## Install the CLI

```sh
brew install heist-security/tap/heist
```

Homebrew builds `heist` from the release's source, installing Go as a build
dependency. Run `heist version` to check the installed release.

## Update the formula for a CLI release

CLI releases are tagged `cmd/heist/vX.Y.Z` in `heist-go`. The **Bump formula**
workflow checks hourly for a newer published release. When it finds one, it
runs `scripts/bump-formula.sh`, which updates the formula's `url` and `sha256`,
and opens a PR that merges when checks pass. Run the workflow by hand from the
Actions tab to pick up a release sooner.

To update by hand, run the same script (it needs `gh` logged in), or use:

```sh
brew bump-formula-pr --version X.Y.Z heist-security/tap/heist
```

Or edit `Formula/heist.rb` yourself and get the hash with:

```sh
curl -fsSL https://github.com/heist-security/heist-go/archive/refs/tags/cmd/heist/vX.Y.Z.tar.gz | shasum -a 256
```

CI audits, installs and tests the formula on macOS and Linux for every pull request.
