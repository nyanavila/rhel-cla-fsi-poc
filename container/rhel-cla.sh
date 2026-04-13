#!/bin/bash
# Pull and run the RHEL CLA offline container stack

# Step 1 - Login
podman login registry.redhat.io

# Step 2 - Pull all images
podman pull registry.redhat.io/rhel-cla/installer-rhel10:latest
podman pull registry.redhat.io/rhel-cla/rag-database-rhel10:latest
podman pull quay.io/ramalama/ramalama:latest
podman pull registry.redhat.io/rhel-cla/rlsapi-rhel10:latest

# Step 3 - Run installer
podman run -u $(id -u):$(id -g) --rm \
    -v $HOME/.config:/config:Z \
    -v $HOME/.local/bin:/config/.local/bin:Z \
    registry.redhat.io/rhel-cla/installer-rhel10:latest install-systemd

# Step 4 - Start the stack
rhel-cla start
rhel-cla status
