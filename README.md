# AISeeU Homebrew tap

Official Homebrew distribution repository for [AISeeU](https://github.com/geomichelon/AISEEU), an Apache-2.0 local-first AI engineering intelligence tool.

## Status: awaiting the first approved pre-release

The alpha.2 formula has been generated and verified against the unsigned macOS ARM64 CI candidate, from source revision `f5ab6233a41627e9dbb96a6e0e91956cef6a28e6`. See the [successful distribution run](https://github.com/geomichelon/AISEEU/actions/runs/50461172239) and [review formula](candidates/0.1.0-alpha.2/aiseeu.rb.review). This file is intentionally outside the installable Formula directory. The release URL does not yet have a verified public asset. Do not install the review file.

## Install (after publication)

On macOS 15 or newer, Apple Silicon:

```sh
brew install geomichelon/tap/aiseeu
aiseeu --version
aiseeu demo
```

Update with `brew update` and `brew upgrade geomichelon/tap/aiseeu`. No Rust compilation or model API key is required for a native installed binary and the synthetic demo.

To evaluate now, use the [prebuilt candidate instructions](https://github.com/geomichelon/AISEEU/blob/feat/alpha2-integrated-candidate/docs/development/HOMEBREW.md). The older verified CI artifact referenced there may expire; use only the exact matching source and artifacts for another run.

## Maintainer publication workflow

1. Complete the [AISeeU release gates](https://github.com/geomichelon/AISEEU/blob/feat/alpha2-integrated-candidate/docs/development/RELEASE_PLAN.md). Approve source on main, create its tag, verify native provenance and publish its pre-release assets and sidecars.
2. Run **Prepare verified release formula** in GitHub Actions by providing the version (e.g. `0.1.0-alpha.2`) and the full approved source SHA. It checks the actual published release, tag, checksum and attestation, regenerates the formula from the release source, and installs/tests it from the release URL on macOS ARM64. It does not publish or modify the tap.
3. Download the workflow's verified formula artifact, review its contents and source revision, place `aiseeu.rb` at `Formula/aiseeu.rb` in a reviewed PR, and merge only after approval. Validate public installation on a clean supported Mac; update the AISeeU README and release notes to announce actual availability.
4. Repeat with each new approved alpha version. Do not use an earlier CI formula blindly: archive hashes may change after rebuilding an approved main commit.

The workflow requires a published pre-release and valid attestations. It has no write permission or automatic publishing trigger. The staged formula is not the published formula.

## License

Apache License 2.0. See [LICENSE](LICENSE).
