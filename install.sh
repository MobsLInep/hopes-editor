#!/bin/bash

# Hopes Text Editor Installation Script

set -e  # Exit on any error

echo "=== Hopes Text Editor Installation ==="
echo

# Check if make is installed
if ! command -v make &> /dev/null; then
    echo "Error: 'make' is not installed. Please install build tools first."
    echo "Ubuntu/Debian: sudo apt install build-essential"
    echo "macOS: xcode-select --install"
    exit 1
fi

# Check if gcc is installed
if ! command -v gcc &> /dev/null; then
    echo "Error: 'gcc' is not installed. Please install a C compiler first."
    exit 1
fi

# Build the editor
echo "Building Hopes Text Editor..."
make clean
make

if [ $? -ne 0 ]; then
    echo "Build failed! Please check for errors above."
    exit 1
fi

# Install the editor
echo "Installing Hopes Text Editor..."
make install

if [ $? -eq 0 ]; then
    echo
    echo "✅ Installation successful!"
    echo "You can now use: hopes filename.txt"
    echo "Try: hopes --help"
else
    echo "Installation failed. You might need sudo privileges."
    exit 1
fi
