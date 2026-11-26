# Kyotu Technology Homebrew tap

This tap installs [Kanjo](https://github.com/Kyotu-Technology/kanjo), an offline cost and limit monitor for Claude Code, with Homebrew on macOS and Linux, on arm64 and x86_64. The formula installs the prebuilt binary of a Kanjo release, pinned to the SHA-256 of its archive; nothing is built from source.

The formula is published from Kanjo 0.2.0 on. Until that release is out, this repository holds no formula and the install command below fails because the tap has no formula yet; install Kanjo with the installers described in the [Kanjo README](https://github.com/Kyotu-Technology/kanjo#readme) instead.

## Install, upgrade and remove

```sh
brew install kyotu-technology/tap/kanjo
kanjo up
```

`kanjo up` connects Kanjo to Claude Code (a status line and three hooks in Claude Code's `settings.json`), installs a per-user background service and opens the dashboard. It asks before it changes anything.

```sh
brew upgrade kanjo
kanjo service install
```

An upgrade replaces the binary but not the server that is already running, so `kanjo service install` restarts the background service on the new version. The status line and the hooks use the new binary straight away.

```sh
kanjo uninstall
brew uninstall kanjo
brew untap kyotu-technology/tap
```

Run `kanjo uninstall` first: it removes the status line, the hooks and the service, and it needs the binary to do so. Your Kanjo data stays unless you add `--purge-data`. The formula prints these steps as caveats when it is installed.

Recent Homebrew versions ask you to trust a third-party tap before they use its formulae by short name. If `brew upgrade kanjo` refuses for that reason, run `brew trust kyotu-technology/tap` once, or use the full name `kyotu-technology/tap/kanjo`.

## Where the formula comes from

The workflow `.github/workflows/update-kanjo.yml` writes `Formula/kanjo.rb`; it is not edited by hand. Every six hours, and when started by hand, it looks up the latest Kanjo release (pre-releases are never committed), downloads its four macOS and Linux archives and `SHA256SUMS`, and checks each archive with `gh attestation verify`: the build provenance must be signed by exactly `.github/workflows/release.yml` of `Kyotu-Technology/kanjo` at that release's tag, on a GitHub-hosted runner. `scripts/gen-formula.sh` then checks the layout of each archive, computes its SHA-256, requires `SHA256SUMS` to list the same value, and renders the formula. The formula is checked with `brew style` and `brew audit --strict`, installed and tested with `brew install` and `brew test` on macOS and Linux runners, each on arm64 and x86_64, and only then committed, when it changed. Releases before Kanjo 0.2.0 are verified and tested in a dry run but never committed (`MIN_VERSION` in the workflow), because those binaries record a path that `brew upgrade` deletes.

The workflow needs no secret. It reads the public Kanjo release and commits through the contents API with this repository's own `GITHUB_TOKEN`, and only the commit job may write contents. Nothing in the Kanjo repository can write to this tap. Whoever can push to this repository can change what Homebrew users install, so its default branch should carry a ruleset that blocks force pushes and deletion; a ruleset that requires pull requests would also block the workflow's commit unless GitHub Actions may bypass it. The workflow commits only to `main` and only from a run on `main`, so the default branch has to be called `main`.

## For maintainers

To publish a new Kanjo release without waiting for the schedule, start the workflow by hand:

```sh
gh workflow run update-kanjo.yml --repo Kyotu-Technology/homebrew-tap
```

The `version` input selects a release other than the latest (`0.2.0` or `v0.2.0`), and `dry_run` runs every check, the rendering and the brew tests without committing; the rendered formula is kept as the run's `formula` artifact. To test the tap before a release that may be published, run it as a dry run against an existing one:

```sh
gh workflow run update-kanjo.yml --repo Kyotu-Technology/homebrew-tap -f version=0.1.0 -f dry_run=true
```

GitHub disables scheduled workflows in a public repository after 60 days without activity. If that happens, `gh workflow enable update-kanjo.yml --repo Kyotu-Technology/homebrew-tap` turns the schedule back on; starting the workflow by hand works either way.

To render the formula locally from archives you have downloaded and verified yourself:

```sh
sh scripts/gen-formula.sh 0.2.0 path/to/release > Formula/kanjo.rb
```

## Licence

The files of this repository are under the Apache License 2.0, like Kanjo; see `LICENSE`.
