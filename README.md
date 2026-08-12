# homebrew-jin

Homebrew tap for [Jin](https://github.com/sapiuwu/jin) — a passive OSINT & recon CLI toolkit built with Go.

## Install

```sh
brew tap sapiuwu/jin
brew install jin
```

## Usage

```sh
jin                       # interactive REPL
jin https://example.com   # full server reconnaissance
jin ports -t example.com  # port scan
jin tech-stack -t example.com --subdomains  # tech fingerprinting + subdomains
```