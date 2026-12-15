# HappyView JavaScript SDKs

JavaScript and TypeScript packages for apps that talk to a [HappyView](https://github.com/gamesgamesgamesgamesgames/happyview) instance.

| Package | What it's for |
| --- | --- |
| [`@happyview/oauth-client`](packages/oauth-client) | The platform-agnostic core: DPoP keys, session registration and restore. |
| [`@happyview/oauth-client-browser`](packages/oauth-client-browser) | Browser apps: Web Crypto, browser storage and the OAuth redirect flow. |
| [`@happyview/oauth-client-node`](packages/oauth-client-node) | Server-side Node.js apps. |
| [`@happyview/lex-agent`](packages/lex-agent) | An `@atproto/lex` agent that authenticates through HappyView. |
| [`@happyview/nsid`](packages/nsid) | AT Protocol NSID validation. |

The guides and API reference are at [happyview.dev](https://happyview.dev/docs/reference/sdk).

These packages lived in the HappyView repository until December 2026. Their history and release tags came with them, and their earlier release notes are on [HappyView's releases page](https://github.com/gamesgamesgamesgamesgames/happyview/releases).

## Development

You need [Bun](https://bun.sh).

```bash
bun install
bun run build
bun run typecheck
bun run test
bun run lint
```

The packages that depend on `@happyview/oauth-client` use its workspace copy, so build it before running their tests on their own.

Merging to `beta` publishes prereleases under npm's `beta` tag, and merging to `main` publishes to `latest`. See [CONTRIBUTING.md](CONTRIBUTING.md) for branches, commit messages and releases.

## License

[MIT](LICENSE.md)
