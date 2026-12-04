# Fedomac OS: Fedora KDE starter Kickstart
# Validate this against the selected Fedora release before building install media.
text
url --url=https://download.fedoraproject.org/pub/fedora/linux/releases/45/Everything/x86_64/os/
keyboard --vckeymap=us --xlayouts='us'
lang en_US.UTF-8
timezone Etc/UTC --utc
network --bootproto=dhcp --activate
rootpw --lock
firstboot --enable
firewall --enabled --service=ssh
selinux --enforcing
bootloader --timeout=3
clearpart --all --initlabel
autopart --type=btrfs

%packages
@^kde-desktop-environment
plasma-workspace
sddm
sddm-kcm
konsole
dolphin
firefox
kate
ark
kde-connect
NetworkManager-wifi
curl
%end

%post --interpreter=/bin/bash --log=/root/fedomac-post.log
set -euo pipefail
# Install the pinned Fedora x86_64 release of Project Utanium.
UTANIUM_RPM=/tmp/utanium-2026.17.0-1.fc45.x86_64.rpm
curl --fail --location --silent --show-error \
  https://github.com/kool-os/project-utanium/releases/download/v2026.17.0/utanium-2026.17.0-1.fc45.x86_64.rpm \
  --output "$UTANIUM_RPM"
echo "08377deb3b355d34b9135a08b42744714c974595bf0e0f2a62d921c90b525011  $UTANIUM_RPM" | sha256sum --check --status || exit 1
dnf -y install "$UTANIUM_RPM"
rm -f "$UTANIUM_RPM"

# Fetch this remix's artwork and install it into the target system.
FEDIT=$(mktemp -d)
curl --fail --location --silent --show-error \
  https://codeload.github.com/kool-os/fedomac-os/tar.gz/refs/heads/main \
  --output "$FEDIT/fedomac.tar.gz"
tar -xzf "$FEDIT/fedomac.tar.gz" -C "$FEDIT"
"$FEDIT"/fedomac-os-*/scripts/install-branding.sh
rm -rf "$FEDIT"
%end

reboot
