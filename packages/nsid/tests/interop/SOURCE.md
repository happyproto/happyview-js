# Interop corpus provenance

Copied verbatim from `bluesky-social/atproto`, path
`interop-test-files/syntax/nsid_syntax_{valid,invalid}.txt`, on 2026-08-14.

Do not hand-edit. To refresh, re-download from upstream and run the test suite;
a diff in behaviour is the signal this package needs updating, not the corpus.

The `happyview-nsid` Rust crate in
[gamesgamesgamesgamesgames/happyview](https://github.com/gamesgamesgamesgamesgames/happyview)
vendors the same two files in `crates/happyview-nsid/tests/interop/`. They must
stay byte-identical. The `nsid-corpus` workflow compares them every week and on
any pull request that changes this directory, so refresh both copies together.
