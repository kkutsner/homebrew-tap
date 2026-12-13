# Homebrew Tap

Homebrew formulae for software maintained by
[kkutsner](https://github.com/kkutsner).

## Kterm

Kterm is distributed as an Apple Silicon macOS application. Its releases are
private, so your GitHub account must have access to
[`kkutsner/kterm`](https://github.com/kkutsner/kterm).

Authenticate with GitHub CLI, then install Kterm:

```sh
brew install gh
gh auth login
brew install --cask kkutsner/tap/kterm
```

## Kvim

Kvim is distributed as native Apple Silicon and Intel macOS binaries. Its
releases are private, so your GitHub account must have access to
[`kkutsner/kvim`](https://github.com/kkutsner/kvim).

Authenticate with GitHub CLI, then install Kvim:

```sh
brew install gh
gh auth login
brew install kkutsner/tap/kvim
```

The formula reads the token managed by GitHub CLI. For non-interactive use,
provide an authorized token through `HOMEBREW_GITHUB_API_TOKEN`.

## kgit

kgit is built from source on macOS, because its releases do not include macOS
binaries yet. The repository is private, so your GitHub account must have access
to [`kkutsner/kgit`](https://github.com/kkutsner/kgit), and `git` must be able to
clone it over HTTPS.

Let GitHub CLI handle git credentials, then install kgit:

```sh
brew install gh
gh auth login
gh auth setup-git
brew install kkutsner/tap/kgit
```
