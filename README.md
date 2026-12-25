# Homebrew tap for eye

[eye](https://github.com/dylankyc/eye) is a local viewer for coding agent sessions.
This tap supports Apple Silicon Macs and Linux on x86-64 or ARM64.

## Install

Add the tap once and trust the eye formula.

```sh
brew tap dylankyc/tap
brew trust --formula dylankyc/tap/eye
brew install eye
```

On older versions of Homebrew without `brew trust`, skip the trust command.
You can also install directly with `brew install dylankyc/tap/eye`.

## Run

```sh
eye --version
eye serve
```

If you previously installed eye using the shell installer, run `type -a eye` to check
which copy your shell uses. You can run the Homebrew copy directly with
`"$(brew --prefix eye)/bin/eye" serve`.

## Upgrade

```sh
brew update
brew upgrade eye
```

## Uninstall

```sh
brew uninstall eye
brew untap dylankyc/tap
```

The formula downloads [official release archives](https://github.com/dylankyc/eye/releases)
and verifies their SHA-256 checksums. The [eye license](https://github.com/dylankyc/eye/blob/main/LICENSE)
applies to the installed binary.
