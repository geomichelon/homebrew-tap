# AISeeU Homebrew tap

Official Homebrew distribution repository for [AISeeU](https://github.com/geomichelon/AISEEU), an Apache-2.0 local-first AI engineering intelligence tool.

## Install AISeeU Community

On macOS 15 or newer, Apple Silicon, with Homebrew:

```sh
brew install --cask geomichelon/tap/aiseeu
aiseeu --version
aiseeu demo
```

The first public pre-release is [v0.1.0-alpha.2](https://github.com/geomichelon/AISEEU/releases/tag/v0.1.0-alpha.2).
The Cask links the precompiled executable without invoking a source build or requiring Xcode for AISeeU installation. No Rust, Python or model API key is required for the installed binary and offline demo. Git is required for project initialization.

If the tap was added before publication, run `brew update` and then install. For future versions use `brew update && brew upgrade --cask geomichelon/tap/aiseeu`.

If you already installed the formula, use `brew uninstall --formula geomichelon/tap/aiseeu` before switching to the Cask. Do not install both at once; they share the same executable name. Project workspaces are not removed by either package.

The pre-existing formula remains available with `brew install --formula geomichelon/tap/aiseeu`, but Homebrew may require current developer tools for that path. Use the Cask by default.

## Experimental alpha.5 — source build

For local development on macOS 15+ Apple Silicon with current Command Line
Tools/Xcode, install the separate keg-only formula from the official tap:

```sh
brew update
brew install --formula geomichelon/tap/aiseeu-alpha
# If already installed: brew upgrade --formula geomichelon/tap/aiseeu-alpha
export PATH="$(brew --prefix geomichelon/tap/aiseeu-alpha)/bin:$PATH"
aiseeu --version
aiseeu demo
```

Expected version: `aiseeu 0.1.0-alpha.5`. This formula compiles the exact
CI-validated source revision (must be integrated into AISeeU main before tap merge) `61efa196ec17b9fdbefe5b801c95189ad0fc27b6` with the Homebrew Rust compiler and
locked Cargo dependencies. It is not a precompiled GitHub release, notarized
binary or attested distribution archive. It may take several minutes to build.
It is keg-only, so it will not replace the existing public Cask; the PATH
change applies only to the current terminal session. Do not disable Gatekeeper.
Alpha.5 includes callsite and model intelligence, recommendation review, paired benchmark validation and the private MCP/dashboard snapshot. These are experimental, read-only analysis features, not validated production savings.
Use only on trusted local development projects; real staging, remote
authorization and independent security review remain outstanding.

## Verification and limitations

The Cask and formula use the actual GitHub Release archive, pinned by SHA-256, from source revision `24ed8588e41a71f42edf5cbdc6939b99392a8af3`. [Distribution CI](https://github.com/geomichelon/AISEEU/actions/runs/50692616810) passed native packaging and attestations; [formula validation CI](https://github.com/geomichelon/homebrew-tap/actions/runs/50693758101) verified the released archive and tested a Homebrew installation on macOS ARM64.

This is an experimental alpha, not a stable or production-ready release. Live provider and authenticated agent acceptance and a real staging pilot remain outstanding. The Linux x86-64 archive is available through GitHub Releases, not this formula. A clean end-user Mac check without Xcode remains a follow-up. The alpha archive is not Apple Developer ID notarized; GitHub attestation is not notarization. Do not disable Gatekeeper or quarantine to install it.

## Maintainer publication workflow

1. Review release gates and approve the exact source revision on main. Build and attest the native candidate, then publish the pre-release archives and checksum sidecars.
2. Run **Prepare verified release formula** with the published version and exact source SHA. The workflow checks the release, tag, checksum and attestation, regenerates the formula, and installs/tests it from the release URL.
3. Review the generated artifact and publish the matching `Casks/aiseeu.rb` and optional `Formula/aiseeu.rb` through a reviewed PR. Run Cask distribution acceptance before activation. Test public install on a clean supported Mac, and update release documentation.
4. Repeat for each approved version. Never reuse a formula from another build or a temporary CI URL.

See [the AISeeU release plan](https://github.com/geomichelon/AISEEU/blob/main/docs/development/RELEASE_PLAN.md).

## License

Apache License 2.0. See [LICENSE](LICENSE).
