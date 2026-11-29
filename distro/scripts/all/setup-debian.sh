#!/bin/bash

set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

DISTRO_SUITE="${1}"

# debootstrap only writes the release pocket into sources.list, so the
# -updates and -security pockets have to be added explicitly. Without them
# debian images ship on point-release package versions and never receive
# security fixes.
MIRROR="https://deb.debian.org/debian"
SECURITY_MIRROR="https://security.debian.org/debian-security"

COMPONENTS="main contrib"

cat > /etc/apt/sources.list << EOF
deb $MIRROR $DISTRO_SUITE $COMPONENTS
deb $MIRROR $DISTRO_SUITE-updates $COMPONENTS
deb $SECURITY_MIRROR $DISTRO_SUITE-security $COMPONENTS
EOF

apt-get update
apt-get dist-upgrade -y
