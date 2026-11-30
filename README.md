# homebrew-tap

Homebrew formulae for [meSingh](https://github.com/meSingh)'s tools. Works on macOS, and on Linux via Homebrew.

```bash
brew install meSingh/tap/polinrider-scanner
polinrider
```

| Formula | What it is |
|---|---|
| [`polinrider-scanner`](Formula/polinrider-scanner.rb) | Detect and clean up after the PolinRider supply-chain campaign. Read-only by default. [Source](https://github.com/meSingh/polinrider-scanner). Called `polinrider-cleaner` up to 2.3.0; `brew upgrade` moves an existing install to the new name. |

| Cask | What it is |
|---|---|
| [`sukhi-play`](Casks/sukhi-play.rb) | A locked-down browser that opens only the websites a grown-up chose. For small children. [Source](https://github.com/meSingh/sukhi-play) |
| [`sidekick`](Casks/sidekick.rb) | Google Tasks as a floating list on your Mac's desktop. [Website](https://heysidekick.app/) |

```bash
brew install --cask meSingh/tap/sukhi-play
brew install --cask meSingh/tap/sidekick
```

Sukhi Play is signed but not notarised, so macOS blocks the first launch and
the cask says how to allow it. That is also why it is here rather than in
homebrew/cask, which no longer accepts software Gatekeeper cannot verify.

Formulae install the prebuilt release binaries, not a git checkout, and pin each checksum.
