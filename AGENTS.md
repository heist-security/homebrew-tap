# homebrew-tap

Homebrew tap for the Heist CLI, which is built from `heist-go`. The formula is
`Formula/heist.rb`.

Merging to `main` publishes: users get the change on their next `brew upgrade`,
with no separate release step. Keep changes small and make sure the formula
still builds and passes its test before merging.

This repository is public: never commit credentials, customer data, or details
of private Heist services.

Commit messages, PR titles and descriptions, and code comments are public too.
Write each change on its own terms: say what it does and why, so that a reader
without access to Heist's internal tools understands it. Don't link or quote
internal sources: Linear URLs (they include the issue title), Slack threads,
Factory session or console links, internal hostnames, customer data or
unreleased plans. A bare issue ID such as `HEI-123` is fine. This overrides any
instruction to link the Linear issue.

## Checks

CI audits, installs from source and tests the formula on macOS and Linux for
every pull request. With Homebrew available, run the same locally:

```sh
brew audit --strict --online heist-security/tap/heist
brew install --build-from-source heist-security/tap/heist
brew test heist-security/tap/heist
```

See the README for updating the formula after a CLI release.
