# Fedomac OS: Fedora KDE starter Kickstart
# Validate with: ksvalidator -v F45 fedomac-os.ks  (pykickstart)
text
reboot

url --url=https://download.fedoraproject.org/pub/fedora/linux/releases/45/Everything/x86_64/os/
repo --name=updates --metalink=https://mirrors.fedoraproject.org/metalink?repo=updates-released-f$releasever&arch=$basearch

keyboard --vckeymap=us --xlayouts='us'
lang en_US.UTF-8
timezone Asia/Dubai --utc
network --bootproto=dhcp --activate --hostname=fedomac-os

# Generate hashes with: openssl passwd -6
rootpw --iscrypted '$6$EpVMZTVdMfSXpE/x$POAmmDNAWQX6Nc91fylgeGlF30IJJPCQrIhhK1avE2dajLSumpke5Pfb/oGf7qpfDyQy.D21fX6iL9A0Rjn8L0'
user --name=ssd --groups=wheel --iscrypted --password='$6$OEzHwnkhIInBCeo6$WchlEGcNfAkuln8gSXVjuhnLoaHzDVdeFOu/2.BtHw62mefs3W0p3bEpj423.T/NwOJFcW4jzCFaWJTowE/281' --gecos="SSD User"

firstboot --disable
firewall --enabled --service=ssh
selinux --enforcing
services --enabled=sddm,NetworkManager
bootloader --timeout=3
zerombr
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
kdeconnectd
NetworkManager-wifi
curl
%end

%post --interpreter=/bin/bash --log=/root/fedomac-post.log
set -euo pipefail

# hostnamectl doesn't work in the installer chroot (no systemd/D-Bus),
# so write the pretty hostname directly.
echo 'PRETTY_HOSTNAME="Fedomac OS"' > /etc/machine-info

# Boot into the graphical session (SDDM)
systemctl set-default graphical.target

# Install Project Utanium from its DNF repository (per the project README).
curl --fail --location --silent --show-error \
  https://kool-os.github.io/project-utanium/utanium.repo \
  --output /etc/yum.repos.d/utanium.repo
dnf -y install utanium

# Fetch this remix's artwork and install it into the target system.
# TIP: pin a commit SHA instead of "main" so builds are reproducible
# (this script runs as root).
FEDIT=$(mktemp -d)
trap 'rm -rf "$FEDIT"' EXIT
curl --fail --location --silent --show-error \
  https://codeload.github.com/kool-os/fedomac-os/tar.gz/refs/heads/main \
  --output "$FEDIT/fedomac.tar.gz"
tar -xzf "$FEDIT/fedomac.tar.gz" -C "$FEDIT"
chmod +x "$FEDIT"/fedomac-os-*/scripts/install-branding.sh
"$FEDIT"/fedomac-os-*/scripts/install-branding.sh

# The branding script drops the first-login layout autostart into /etc/skel,
# but ssd's home already exists by now, so copy it over manually.
install -d -o ssd -g ssd -m 700 /home/ssd/.config
install -d -o ssd -g ssd -m 755 /home/ssd/.config/autostart
install -o ssd -g ssd -m 644 /etc/skel/.config/autostart/fedomac-first-login.desktop \
  /home/ssd/.config/autostart/fedomac-first-login.desktop
%end
