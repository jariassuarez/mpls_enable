#!/bin/bash

# enable_mpls.sh: Persistently enable MPLS on Linux
# Run as root: sudo bash enable_mpls.sh

set -e

MODULES_CONF="/etc/modules-load.d/mpls.conf"

# Must run as root
if [[ $EUID -ne 0 ]]; then
  echo "Error: please run as root (sudo bash $0)" >&2
  exit 1
fi

echo "==> Loading MPLS kernel modules..."
modprobe mpls_router
modprobe mpls_iptunnel
modprobe mpls_gso 2>/dev/null && echo "  mpls_gso loaded" || echo "  mpls_gso not available (skipping)"

echo "==> Writing module autoload config to $MODULES_CONF..."
cat > "$MODULES_CONF" <<EOF
# MPLS kernel modules - managed by enable_mpls.sh
mpls_router
mpls_iptunnel
mpls_gso
EOF

echo ""
echo "Done! MPLS modules loaded and will persist on reboot."
echo "Config file written: $MODULES_CONF"
