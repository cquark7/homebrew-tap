# cquark7 Homebrew Tap

Homebrew formulae for tools by [cquark7](https://github.com/cquark7).

## Formulae

| Formula | Description |
| --- | --- |
| [withhold](https://github.com/cquark7/withhold) | Keep secrets off disk, out of logs, and away from AI coding agents |

## Install

```sh
brew install cquark7/tap/withhold
```

Homebrew 6.0+ requires explicit trust for third-party taps. The fully qualified
command above trusts only that formula. To tap first and install by short name,
trust the formula explicitly:

```sh
brew tap cquark7/tap
brew trust --formula cquark7/tap/withhold
brew install withhold
```

Avoid whole-tap trust unless you intend to trust every current and future
formula in this tap.

Each formula is generated and updated by its project's release workflow on
stable releases, with platform-specific SHA-256 checksums pinned in
`Formula/<name>.rb`. Release archives include Sigstore build-provenance
attestations, which can be checked with
`gh attestation verify <archive> -R cquark7/<project>`.
