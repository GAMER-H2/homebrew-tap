# GAMER-H2's Homebrew tap

Packages for [Homebrew](https://brew.sh).

> [!WARNING]
> The projects marked **AI** are completely AI coded. Be cautious and look through their
> code before you trust them.

| Package | What it is | Works on | |
| --- | --- | --- | --- |
| [`pint`](https://github.com/GAMER-H2/pint) | One command for Homebrew and MacPorts | macOS 13 or newer | **AI** |
| [`pintpour`](https://github.com/GAMER-H2/PintPour) | Menu bar app that keeps Homebrew and MacPorts up to date | macOS 14 or newer | **AI** |

## Install

```sh
brew install gamer-h2/tap/pint
```

PintPour needs pint, and Homebrew only trusts the packages you name, so name both. Then
run `pintpour` once, which puts the app in `/Applications` and opens it:

```sh
brew install gamer-h2/tap/pint gamer-h2/tap/pintpour
pintpour
```

With only `pintpour` named, Homebrew stops and asks you to trust `pint`. To trust
everything here, now and in future, run `brew trust gamer-h2/tap` instead.

Use the full names. Homebrew has an unrelated package that is also called `pint`.
Updates arrive with `brew upgrade` or `pint up`.

If you installed pint another way before, delete that copy first:
`rm "$(brew --prefix)/bin/pint"`. PintPour in `/Applications` is replaced for you.
Before uninstalling PintPour, run `pintpour --remove`.

## Maintaining

- **New release:** a daily job opens a pull request when a project has a new release.
  Merge it to publish. To do it by hand, run
  `brew bump-formula-pr --write-only --commit --version=X gamer-h2/tap/NAME` and push.
- **New project:** add `Formula/NAME.rb`, for macOS, Linux or both (`depends_on :macos`
  or `depends_on :linux` limits it). Ready-made Mac apps go in `Casks/` and need to be
  notarised by Apple.
- **Check it:** `brew style gamer-h2/tap`, `brew audit --strict --online gamer-h2/tap/NAME`
  and `brew test gamer-h2/tap/NAME`.
