# JobVM Homebrew tap

This tap installs the `jobvm` CLI from the public releases of [JobVM/cli](https://github.com/JobVM/cli).

## Install

```sh
brew install jobvm/tap/jobvm
```

Newer Homebrew versions require trusting third-party formulae first. If Homebrew asks, run `brew trust --formula jobvm/tap/jobvm` and then install.

## Upgrade

```sh
brew upgrade jobvm
```

## Verify

```sh
jobvm version
```

For Cosign signature verification of the release archives, see [https://jobvm.dev/docs/security/](https://jobvm.dev/docs/security/).

## Supported platforms

- macOS: `arm64`, `amd64`
- Linux: `arm64`, `amd64`

## Links

- Quickstart: [https://jobvm.dev/try/](https://jobvm.dev/try/)
- CLI reference: [https://jobvm.dev/docs/cli/](https://jobvm.dev/docs/cli/)
- CLI source and releases: [https://github.com/JobVM/cli](https://github.com/JobVM/cli)
- Website: [https://jobvm.dev](https://jobvm.dev)

## Maintenance

The workflow `update formula` looks for a new `JobVM/cli` release each hour. It checks the signature, tests the new formula on macOS and Linux, and commits it. To start it at once:

```sh
gh workflow run update.yml --repo JobVM/homebrew-tap
```

To update `Formula/jobvm.rb` by hand (needs [cosign](https://docs.sigstore.dev/cosign/system_config/installation/)):

```sh
./scripts/update-formula.sh X.Y.Z
```

## License

The files in this tap repository use the Apache License 2.0 (`LICENSE`).
The `jobvm` binary uses `Apache-2.0 AND Elastic-2.0`. See the license files installed in `$(brew --prefix jobvm)` and in [JobVM/cli](https://github.com/JobVM/cli).
