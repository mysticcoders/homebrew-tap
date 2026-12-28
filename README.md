# Mystic Coders Homebrew tap

Homebrew casks and formulae for apps and tools from [Mystic Coders](https://github.com/mysticcoders).

```sh
brew tap mysticcoders/tap
```

## Casks

| Cask | Install | About |
| --- | --- | --- |
| [Volant](https://usevolant.com) | `brew install --cask mysticcoders/tap/volant` | A free, open-source, sandboxed launcher for macOS 15 or later on Apple silicon. Source: [mysticcoders/volant](https://github.com/mysticcoders/volant). Updates itself through Sparkle; `brew upgrade --cask` also works. |

## Formulae

| Formula | Install | About |
| --- | --- | --- |
| [Dragonscan](https://dragonscan.ai) | `brew install mysticcoders/tap/dragonscan` | Scores how ready a git repository is for AI coding agents, from 0 to 100. Source: [mysticcoders/dragonscan](https://github.com/mysticcoders/dragonscan). |

## Updates

Entries here are not edited by hand.

- **Volant:** its release process updates the cask.
- **Dragonscan:** a [workflow](.github/workflows/update-dragonscan.yml) checks PyPI every six hours. When there's a new version, it installs and tests it on a Mac, then updates the formula. To update right after a release, run `gh workflow run update-dragonscan.yml -R mysticcoders/homebrew-tap`.
