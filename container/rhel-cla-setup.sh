#!/bin/bash
# RHEL CLA Offline Container Stack Setup

echo "[1/4] Login to Red Hat registry..."
podman login registry.redhat.io

echo "[2/4] Pulling container images..."
podman pull registry.redhat.io/rhel-cla/installer-rhel10:latest
podman pull registry.redhat.io/rhel-cla/rag-database-rhel10:latest
podman pull quay.io/ramalama/ramalama:latest
podman pull registry.redhat.io/rhel-cla/rlsapi-rhel10:latest

echo "[3/4] Running installer..."
podman run -u $(id -u):$(id -g) --rm \
    -v $HOME/.config:/config:Z \
    -v $HOME/.local/bin:/config/.local/bin:Z \
    registry.redhat.io/rhel-cla/installer-rhel10:latest install-systemd

echo "[4/4] Starting stack..."
rhel-cla start
rhel-cla status
