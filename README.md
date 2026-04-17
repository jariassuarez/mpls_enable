# enable_mpls.sh

Loads MPLS kernel modules and makes them persist across reboots.

## Modules

- `mpls_router`
- `mpls_iptunnel`
- `mpls_gso` (optional, skipped if unavailable)

## Usage

```bash
sudo bash enable_mpls.sh
```

## What it does

1. Loads modules immediately via `modprobe`
2. Writes `/etc/modules-load.d/mpls.conf` for autoload on boot

## Requirements

- Linux kernel 4.1+
- Root privileges
