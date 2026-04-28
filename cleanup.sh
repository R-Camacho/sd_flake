#!/usr/bin/env bash
set -e

echo "==> Cleaning up blockchain-ist-env dependencies..."

# We use -Rns to remove the packages, their unneeded dependencies, and global configuration files.
# WARNING: We intentionally exclude 'zlib' and 'glibc' because removing them will destroy your OS.
sudo pacman -Rns jdk17-openjdk maven protobuf grpc || echo "Some packages were already removed or are in use by other packages."

echo "==> Removing environment launcher..."
rm -f enter_env.sh

echo "==> Cleanup complete!"
