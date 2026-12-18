# homebrew-jin

Homebrew tap for [Jin](https://github.com/sapiuwu/jin) — a passive OSINT & recon
CLI toolkit built with Go. Jin gathers server, network, and technology-stack
information about a target using **passive, safe techniques — no active
exploitation**.

## Install

```sh
brew tap sapiuwu/jin
brew install jin
```

## Upgrade

```sh
brew update
brew upgrade jin
```

## Usage

```sh
jin                                   # interactive REPL (recommended)
jin https://example.com               # full server reconnaissance
jin info -t example.com               # server info + security grade (A+–F)
jin ports -t example.com -p 80,443    # TCP port scan
jin tech-stack -t example.com --cve   # fingerprint stack + known CVEs (CISA KEV aware)
jin dns -t example.com                # DNS records (NS, MX, TXT)
jin whois -t example.com              # registration data (RDAP)
jin scan -t example.com -o report.json # combined info + ports + tech-stack
```

Run `jin help` for the full command and flag reference. Highlights:

- **Security grade** (0–100, A+→F) for quick posture checks and CI gates
  (`--min-grade`, `--fail-on-low`).
- **Technology fingerprinting** with confidence levels and evidence; `--subdomains`
  adds passive subdomain + DNS discovery.
- **Vulnerability awareness** — `--cve` cross-references detected versions against
  the NVD (newest-first) and flags CISA KEV confirmed-exploited CVEs. Informational
  only; Jin never executes or deploys an exploit.
- **Automation-friendly** — `--json`, `--output`, and valid SARIF 2.1.0
  (`--format sarif`) for GitHub code scanning.

Full documentation: <https://github.com/sapiuwu/jin#readme>

## License

Apache-2.0. See [Jin's LICENSE](https://github.com/sapiuwu/jin/blob/master/LICENSE).
