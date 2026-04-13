#!/bin/bash
# Run on CONNECTED machine to bundle images for air-gapped transfer

echo "Saving all RHEL CLA images to tar bundle..."
podman save -o rhel-cla-installer-images.tar \
    registry.redhat.io/rhel-cla/installer-rhel10:latest \
    registry.redhat.io/rhel-cla/rag-database-rhel10:latest \
    quay.io/ramalama/ramalama:latest \
    registry.redhat.io/rhel-cla/rlsapi-rhel10:latest

echo "Done. Transfer rhel-cla-installer-images.tar to air-gapped system."
echo "File size: $(du -sh rhel-cla-installer-images.tar)"
