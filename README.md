# fail2ban-installer-configurator

A Bash installer/configurator for Fail2Ban that supports apt and yum based systems, copies a jail.local file, and enables the service.

## Key features

- DRY_RUN mode enabled by default
- Supports apt-get or yum installation paths
- Copies a configurable jail file into /etc/fail2ban/jail.local
- Enables and starts the fail2ban service

## Project structure

- `install_fail2ban.sh` — Installer and configurator script

## Requirements

- Bash
- sudo privileges
- A valid jail.local file

## Setup

```bash
git clone https://github.com/biprajit007/fail2ban-installer-configurator.git
cd fail2ban-installer-configurator
chmod +x install_fail2ban.sh
```

## Usage

### jail.local example

```json
[sshd]
enabled = true
port = ssh
logpath = /var/log/auth.log
maxretry = 5
```

### Run safely first

```bash
DRY_RUN=true JAIL_PATH=./jail.local ./install_fail2ban.sh
```

### Apply for real

```bash
DRY_RUN=false JAIL_PATH=./jail.local ./install_fail2ban.sh
```

## Safety notes

- This script installs packages and writes into /etc/fail2ban. Validate your jail.local carefully.
- Use dry-run mode before making host changes.

## Limitations / next improvements

- No distro-specific template generation
- Assumes systemctl is available
- No backup of existing /etc/fail2ban/jail.local
