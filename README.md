# bytebeast/homebrew-check-endpoint

Homebrew formulae for [check-endpoint](https://github.com/bytebeast/check-endpoint).

## Install

```bash
brew install bytebeast/check-endpoint/check-endpoint
```

Or `brew tap bytebeast/check-endpoint` once and then `brew install check-endpoint`.

The formula builds pycurl against Homebrew's `curl`, so `--http3-only` works
on macOS too, not just Linux.

## Updating the formula

`autobump.yml` runs daily, checks check-endpoint's tags and opens a PR bumping
`url` and `sha256` when a new release appears. CI (`brew test-bot`) runs on that
PR; merge it once it passes. To bump by hand instead:

```bash
brew bump-formula-pr --no-fork --version X.Y.Z bytebeast/check-endpoint/check-endpoint
```

The `pycurl` resource is not bumped automatically. To move it, update `url`
and `sha256` in the formula to the sdist's "Source" link and hash from
<https://pypi.org/project/pycurl/#files> (audit rejects `/packages/source/` URLs).
