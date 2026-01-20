#!/bin/bash
set -eux

# === Final Cleanup ===

# Clean apt cache
apt clean
rm -rf /var/lib/apt/lists/*

# Regenerate locales to ensure only en and ar exist
# This helps reduce size by removing archive files for other locales
if command -v locale-gen &> /dev/null; then
    locale-gen --purge en_US.UTF-8 ar_EG.UTF-8
fi

# Remove temporary files
rm -rf /tmp/* /var/tmp/*
