# Homebrew tap for fbrescue

Install [fbrescue](https://github.com/formeo/fbrescue) on macOS or Linux with
[Homebrew](https://brew.sh):

```sh
brew tap formeo/tap
brew install fbrescue
```

If Homebrew asks you to trust the third-party tap, run `brew trust formeo/tap`
and retry the installation.

The formula installs the statically linked binary from the signed fbrescue
release. No Firebird client library, cgo, Go compiler or other runtime is
required.

On Linux, Homebrew may install its own toolchain along with a source Formula.
The release archive remains the smallest download for users who do not
otherwise use Homebrew.

Supported platforms:

- macOS on Intel and Apple Silicon;
- Linux on amd64 and arm64.

Upgrade later with:

```sh
brew update
brew upgrade fbrescue
```

## Updating the formula

For a new fbrescue release, update the four URL/SHA-256 pairs in
`Formula/fbrescue.rb`; Homebrew infers the version from the URL. Take the
hashes only from the release's `SHA256SUMS`. Then run:

```sh
brew audit --strict --formula formeo/tap/fbrescue
brew reinstall formeo/tap/fbrescue
brew test formeo/tap/fbrescue
```

## Maintainer checks

The formula's test runs the installed binary and checks its exact version.
The release archives and their checksums are produced by the fbrescue release
workflow. Report packaging issues here; report recovery issues in the main
repository.
