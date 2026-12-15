# Contributing

- Open pull requests against `beta`. `main` is updated from `beta` when a prerelease is promoted.
- Sign off every commit with `git commit -s`. The `DCO` check is required.
- Write commit messages as [Conventional Commits](https://www.conventionalcommits.org/). Releases are versioned from them: `fix` cuts a patch, `feat` a minor, and a breaking change a major. A commit counts toward each package whose files it changes.
- Pull requests merge with a merge commit, so every commit lands as written, trailers included.

## Releases

Each package releases on its own with [semantic-release](https://semantic-release.gitbook.io/) and [semantic-release-monorepo](https://github.com/pmowrer/semantic-release-monorepo). Tags look like `@happyview/oauth-client-v1.4.3`.

| Branch | npm dist-tag |
| --- | --- |
| `main` | `latest` |
| `beta` | `beta` (prereleases such as `1.5.0-beta.3`) |

Merging releases. Every push to `main` or `beta` runs `release.yml`, which builds, typechecks, tests and lints everything, then publishes each package whose commits since its last tag call for a version. A package with nothing to release publishes nothing. Runs on the same branch queue behind each other rather than overlapping.

To re-run a release, or to see what it would publish, dispatch it:

```bash
gh workflow run release.yml --ref beta                  # dry run: prints the versions it would publish
gh workflow run release.yml --ref beta -f release=true  # publish
```

A run releases `oauth-client` first, because `oauth-client-browser`, `oauth-client-node` and `lex-agent` depend on it. Before each of those publishes, `scripts/resolve-workspace-deps.sh` replaces its `workspace:*` range with the version that run just published, or else the one published on that channel. Publishing uses npm trusted publishing, so no npm token is stored anywhere.

## The NSID corpus

`packages/nsid/tests/interop/` and the `happyview-nsid` Rust crate in HappyView vendor the same atproto interop corpus. The `nsid corpus` workflow checks every week that the two copies still match. Update both together.

## License of contributions

By contributing, you agree that your contribution is licensed under the MIT License ([LICENSE.md](LICENSE.md)), and your `Signed-off-by` line certifies the [Developer Certificate of Origin](https://developercertificate.org/) for it.
