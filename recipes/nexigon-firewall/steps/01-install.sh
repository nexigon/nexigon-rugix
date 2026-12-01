#!/usr/bin/env bash

set -euo pipefail

install -D -m 644 "${RECIPE_DIR}/files/nexigon-firewall.service" -t /etc/systemd/system
install -D -m 755 "${RECIPE_DIR}/files/nexigon-firewall-restore" -t /usr/libexec/nexigon
install -D -m 644 "${RECIPE_DIR}/files/nexigon-firewall-fallback.nft" -t /usr/share/nexigon
systemctl enable nexigon-firewall

# The ruleset of Debian's nftables service begins with `flush ruleset`, which
# would delete the firewall of Nexigon Agent.
systemctl disable nftables.service
