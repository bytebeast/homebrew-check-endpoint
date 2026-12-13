# bytebeast/homebrew-check-endpoint

[![brew test-bot](https://github.com/bytebeast/homebrew-check-endpoint/actions/workflows/tests.yml/badge.svg)](https://github.com/bytebeast/homebrew-check-endpoint/actions/workflows/tests.yml)

Homebrew tap for [check-endpoint](https://github.com/bytebeast/check-endpoint),
a live per-phase HTTP timing probe: DNS, TCP, TLS, first byte and body, each
printed the moment it completes.

## Install

```bash
brew install bytebeast/check-endpoint/check-endpoint
check-endpoint -c 10 --stats https://example.com
```

Or `brew tap bytebeast/check-endpoint` once and then `brew install check-endpoint`.
In a `Brewfile`:

```ruby
tap "bytebeast/check-endpoint"
brew "check-endpoint"
```

Upgrade with `brew upgrade check-endpoint`, remove with
`brew uninstall check-endpoint && brew untap bytebeast/check-endpoint`.

## What you get

- `check-endpoint` on `PATH`, running from its own Python virtualenv, so it
  doesn't touch your system or project Pythons.
- pycurl built against Homebrew's curl and OpenSSL rather than PyPI's wheel.
  That curl has HTTP/3, so `--http3-only` works, which a plain `pip install
  pycurl` doesn't give you on any platform.
- Works on macOS and Linux. There are no bottles, so it builds from source,
  which takes a few seconds and needs the Command Line Tools on macOS (Homebrew
  already requires them).

Check it picked up HTTP/3: `check-endpoint --http3-only https://cloudflare.com`
should show `h3` in the `PROTO` column.

Usage, flags and docs live in the
[check-endpoint README](https://github.com/bytebeast/check-endpoint#readme).
Bugs in the tool go to
[check-endpoint issues](https://github.com/bytebeast/check-endpoint/issues);
install problems go here.

## Maintaining

New check-endpoint releases arrive on their own. `autobump.yml` runs daily,
checks check-endpoint's tags, and opens a PR bumping `url` and `sha256`.
`brew test-bot` builds and tests that PR on macOS and Linux; merge it once it's
green. The PR is opened with the `bytebeast-check-endpoint-release` GitHub App
token (`RELEASE_APP_CLIENT_ID` variable, `RELEASE_APP_PRIVATE_KEY` secret),
because PRs opened with `GITHUB_TOKEN` don't trigger CI.

To bump by hand instead:

```bash
brew bump-formula-pr --no-fork --version X.Y.Z bytebeast/check-endpoint/check-endpoint
```

Things autobump doesn't cover:

- **The `pycurl` resource.** Update `url` and `sha256` in the formula to the
  sdist's "Source" link and hash from <https://pypi.org/project/pycurl/#files>.
  Audit rejects `/packages/source/` URLs.
- **The OpenSSL dependency.** pycurl links libssl itself, so the formula's
  `openssl@N` must match the one Homebrew's curl uses (`brew deps curl`), or
  the process loads two OpenSSLs.

Before pushing a change, run what CI runs:

```bash
brew style bytebeast/check-endpoint
brew audit --strict --online bytebeast/check-endpoint/check-endpoint
```

`brew style` also runs actionlint over the workflows, using
`.github/actionlint.yaml`.
