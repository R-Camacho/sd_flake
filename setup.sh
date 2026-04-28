#!/usr/bin/env bash
set -e

echo "==> Updating package databases..."
sudo pacman -Sy

echo "==> Installing dependencies..."
# Note: glibc and zlib are core system packages on Arch, but we include them with --needed 
# to ensure they are present without reinstalling them unnecessarily.
sudo pacman -S --needed jdk17-openjdk maven protobuf grpc zlib glibc

echo "==> Creating the environment launcher..."

# Create a script to launch the subshell with the correct exports
cat << 'EOF' > enter_env.sh
#!/usr/bin/env bash

# Arch Linux installs OpenJDK 17 here:
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export PATH="$JAVA_HOME/bin:$PATH"
export PROTOC=/usr/bin/protoc

echo "---------------------------------------------------"
echo " Entering blockchain-ist-env (Arch Native)"
echo " JAVA_HOME : $JAVA_HOME"
echo " PROTOC    : $PROTOC"
echo " Type 'exit' to leave this environment."
echo "---------------------------------------------------"

# Launch the interactive bash shell, mimicking the Nix fhs.env
exec bash
EOF

chmod +x enter_env.sh

echo "==> Setup complete!"
echo "==> Run './enter_env.sh' to enter your development environment."

