#!/usr/bin/env bash
#
# install_deps.sh
# Installs the compilers/runtimes required by the multi-language Makefile:
#   - gcc / g++      (C, C++)
#   - default-jdk    (javac, java)
#   - mono-complete  (mcs, mono — C#)
#   - python3
#
# Supports: Debian/Ubuntu (apt), Fedora/RHEL (dnf), Arch (pacman)
# Usage: chmod +x install_deps.sh && ./install_deps.sh

set -euo pipefail

echo "===== Detecting package manager ====="

if command -v apt-get >/dev/null 2>&1; then
    PKG_MANAGER="apt"
elif command -v dnf >/dev/null 2>&1; then
    PKG_MANAGER="dnf"
elif command -v yum >/dev/null 2>&1; then
    PKG_MANAGER="yum"
elif command -v pacman >/dev/null 2>&1; then
    PKG_MANAGER="pacman"
else
    echo "Error: No supported package manager found (apt, dnf, yum, pacman)."
    exit 1
fi

echo "Detected package manager: $PKG_MANAGER"

# Use sudo if not running as root
SUDO=""
if [ "$(id -u)" -ne 0 ]; then
    if command -v sudo >/dev/null 2>&1; then
        SUDO="sudo"
    else
        echo "Error: This script needs root privileges (sudo not found)."
        exit 1
    fi
fi

install_apt() {
    echo "===== Updating package lists ====="
    $SUDO apt-get update

    echo "===== Installing build tools (gcc, g++) ====="
    $SUDO apt-get install -y build-essential

    echo "===== Installing Java (JDK) ====="
    $SUDO apt-get install -y default-jdk

    echo "===== Installing Mono (C#) ====="
    $SUDO apt-get install -y mono-complete

    echo "===== Installing Python3 ====="
    $SUDO apt-get install -y python3
}

install_dnf_yum() {
    local MGR=$1
    echo "===== Installing build tools (gcc, g++) ====="
    $SUDO $MGR install -y gcc gcc-c++ make

    echo "===== Installing Java (JDK) ====="
    $SUDO $MGR install -y java-latest-openjdk-devel || $SUDO $MGR install -y java-devel

    echo "===== Installing Mono (C#) ====="
    $SUDO $MGR install -y mono-complete || echo "Warning: mono-complete not found in default repos; you may need the Mono project repo (see https://www.mono-project.com/download/stable/)."

    echo "===== Installing Python3 ====="
    $SUDO $MGR install -y python3
}

install_pacman() {
    echo "===== Syncing package databases ====="
    $SUDO pacman -Sy --noconfirm

    echo "===== Installing build tools (gcc, g++) ====="
    $SUDO pacman -S --noconfirm base-devel gcc

    echo "===== Installing Java (JDK) ====="
    $SUDO pacman -S --noconfirm jdk-openjdk

    echo "===== Installing Mono (C#) ====="
    $SUDO pacman -S --noconfirm mono

    echo "===== Installing Python3 ====="
    $SUDO pacman -S --noconfirm python
}

case "$PKG_MANAGER" in
    apt)     install_apt ;;
    dnf)     install_dnf_yum dnf ;;
    yum)     install_dnf_yum yum ;;
    pacman)  install_pacman ;;
esac

echo ""
echo "===== Verifying installations ====="
for tool in gcc g++ javac java mcs mono python3; do
    if command -v "$tool" >/dev/null 2>&1; then
        VERSION=$("$tool" --version 2>&1 | head -n 1)
        printf "  %-8s OK  (%s)\n" "$tool" "$VERSION"
    else
        printf "  %-8s MISSING\n" "$tool"
    fi
done

echo ""
echo "===== Done ====="