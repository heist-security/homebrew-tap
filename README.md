# Heist Homebrew tap

Homebrew formulae for [Heist](https://github.com/heist-security/heist-go).

## Install the CLI

```sh
brew install heist-security/tap/heist
```

Homebrew builds `heist` from the release's source, installing Go as a build
dependency. Run `heist version` to check the installed release.

## Update the formula for a CLI release

CLI releases are tagged `cmd/heist/vX.Y.Z` in `heist-go`. After a release is
published, update the formula's `url` and `sha256`:

```sh
brew bump-formula-pr --version X.Y.Z heist-security/tap/heist
```

Or edit `Formula/heist.rb` by hand and get the hash with:

```sh
curl -fsSL https://github.com/heist-security/heist-go/archive/refs/tags/cmd/heist/vX.Y.Z.tar.gz | shasum -a 256
```

CI audits, installs and tests the formula on macOS and Linux for every pull request.
