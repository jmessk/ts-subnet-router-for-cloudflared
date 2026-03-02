#!/bin/bash

# Reference: <https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/configure-tunnels/tunnel-with-firewall/>

# Cloudflare Tunnel - Required (port 7844)
# region1.v2.argotunnel.com
REGION1_IPS=(
    198.41.192.167/32
    198.41.192.67/32
    198.41.192.57/32
    198.41.192.107/32
    198.41.192.27/32
    198.41.192.7/32
    198.41.192.227/32
    198.41.192.47/32
    198.41.192.37/32
    198.41.192.77/32
)

# region2.v2.argotunnel.com
REGION2_IPS=(
    198.41.200.13/32
    198.41.200.193/32
    198.41.200.33/32
    198.41.200.233/32
    198.41.200.53/32
    198.41.200.63/32
    198.41.200.113/32
    198.41.200.73/32
    198.41.200.43/32
    198.41.200.23/32
)

# Cloudflare Tunnel - Optional (port 443)
# api.cloudflare.com / update.argotunnel.com (software update)
UPDATE_IPS=(
    104.19.192.29/32
    104.19.192.177/32
    104.19.192.175/32
    104.19.193.29/32
    104.19.192.174/32
    104.19.192.176/32
    104.18.25.129/32
    104.18.24.129/32
)

# cloudflareaccess.com (--access option only)
ACCESS_IPS=(
    104.19.194.29/32
    104.19.195.29/32
)

# pqtunnels.cloudflareresearch.com (post-quantum error reporting)
PQ_IPS=(
    104.18.4.64/32
    104.18.5.64/32
)

ALL_IPS=(
    "${REGION1_IPS[@]}"
    "${REGION2_IPS[@]}"
    "${UPDATE_IPS[@]}"
    "${ACCESS_IPS[@]}"
    "${PQ_IPS[@]}"
)

ROUTES=$(IFS=,; echo "${ALL_IPS[*]}")

sudo tailscale set --advertise-routes="${ROUTES}"
