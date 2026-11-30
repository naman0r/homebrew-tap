# Naman's Homebrew tap

## Canvas Buddy

```sh
brew install naman0r/tap/canvas-buddy
canvas-buddy
```

Prebuilt packages are available for Apple Silicon on macOS 14+ and Intel on macOS 15+. Other platforms may require a source build and an up-to-date compiler toolchain.

**Personal-testing release:** the current Canvas connection uses a personal token. Broader account onboarding needs OAuth; see the [launch review](https://github.com/naman0r/canvas-buddy/blob/main/docs/REVIEW.md). The source preview includes an offline fictional-data demo, which is not yet in this Homebrew release.

For personal testing, connect your Canvas URL and access token in first-run setup. For model answers, use an authenticated Codex/OpenCode CLI or a local Ollama chat model. Ollama embeddings are optional; keyword search works without them. No models are downloaded by the formula.

```sh
canvas-buddy doctor
canvas-buddy self-test
brew update
brew upgrade naman0r/tap/canvas-buddy
```

[Source, setup and privacy details](https://github.com/naman0r/canvas-buddy).

The formula installs an isolated Python environment using checksummed prebuilt packages, with a versioned source release and pinned dependency archives as the fallback. Uninstalling keeps your private Canvas data; see the app README for deletion instructions.

## Burrow

```sh
brew install naman0r/tap/burrow
burrow demo
```

Burrow reads a repository's CodeRabbit review history, finds the mistakes that keep coming back, and drafts `AGENTS.md` rules. `burrow demo` writes a sample report from made-up data and needs no keys. Real runs need the GitHub CLI and the Codex CLI logged in, and a TypeSafe API key. See the [source and setup](https://github.com/naman0r/burrow) and the [project site](https://burrow-reviews.vercel.app).

The formula installs the TypeScript sources and runs them with Homebrew's Node. It has no other dependencies.

## Maintainer checks

```sh
brew style naman0r/tap/canvas-buddy
brew install --build-from-source naman0r/tap/canvas-buddy
brew test naman0r/tap/canvas-buddy
brew style naman0r/tap/burrow
brew test naman0r/tap/burrow
```

Regenerate release URLs/resources using `scripts/homebrew_formula.py` in the source repository. Test before pushing updates; never move a published source tag.
