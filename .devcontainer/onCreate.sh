#!/bin/bash

set -euo pipefail
sudo apt-get update && sudo apt-get install -y --no-install-recommends \
        build-essential \
        ninja-build \
        pkg-config \
        flex \
        bison \
        libglib2.0-dev \
        libpixman-1-dev \
        zlib1g-dev \
        libzstd-dev \
        libfdt-dev \
        libslirp-dev \
        libguestfs-tools \
        isc-dhcp-client \
        linux-image-generic \
        make \
        git
sudo chmod 0644 /boot/vmlinuz-*
sudo chmod 666 /dev/kvm
conda config --add channels https://conda.simbricks.io/stable
conda install -y simbricks-lib simbricks-local
make python-develop
