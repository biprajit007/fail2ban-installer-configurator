# Fail2Ban Installer & Configurator

One-command helper to install Fail2Ban and apply a baseline jail configuration.

## Features
- apt/yum install support
- Dry-run mode
- Bundled example `jail.local`

## Usage
```bash
DRY_RUN=true ./install_fail2ban.sh
```

## Disclaimer
This tool changes security services when dry-run is disabled. Validate the jail configuration for your environment.
