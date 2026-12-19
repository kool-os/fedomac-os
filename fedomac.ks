# Fedomac OS: Fedora KDE Kickstart (Plasma Login Manager + Plasma Setup)
# Validate with: ksvalidator -v F45 fedomac.ks   (pykickstart)
text
reboot

url --url=https://download.fedoraproject.org/pub/fedora/linux/releases/45/Everything/x86_64/os/
repo --name=updates --metalink=https://mirrors.fedoraproject.org/metalink?repo=updates-released-f$releasever&arch=$basearch

keyboard --vckeymap=us --xlayouts='us'
lang en_US.UTF-8
timezone Asia/Dubai --utc
network --bootproto=dhcp --activate --hostname=fedomac-os

# No user account and no password hashes in this file on purpose.
# Plasma Setup creates the user on first boot, so nothing secret lives in the repo.
rootpw --lock

firstboot --disable
firewall --enabled --service=ssh
selinux --enforcing
services --enabled=plasmalogin,NetworkManager
bootloader --timeout=3
zerombr
clearpart --all --initlabel
autopart --type=btrfs

%packages
# The group pulls in Plasma, Plasma Login Manager and Plasma Setup.
@kde-desktop
# Named explicitly so a group change can't silently drop the desktop.
plasma-desktop
plasma-workspace
plasma-login-manager
kcm-plasmalogin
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
# No "set -e" on purpose: one failed download must not abort the whole install.
set -uo pipefail

echo 'PRETTY_HOSTNAME="Fedomac OS"' > /etc/machine-info

# Boot into the graphical session with Plasma Login Manager.
systemctl set-default graphical.target
systemctl enable --force plasmalogin.service || echo "WARN: could not enable plasmalogin"

# First-boot account creation (Plasma Setup).
systemctl enable plasma-setup.service || echo "WARN: could not enable plasma-setup"

# Branding first, since it is the core of the remix.
# TIP: pin a commit SHA instead of "main" so builds are reproducible.
FEDIT=$(mktemp -d)
if curl --fail --location --silent --show-error \
     https://codeload.github.com/kool-os/fedomac-os/tar.gz/refs/heads/main \
     --output "$FEDIT/fedomac.tar.gz" \
   && tar -xzf "$FEDIT/fedomac.tar.gz" -C "$FEDIT"; then
  chmod +x "$FEDIT"/fedomac-os-*/scripts/install-branding.sh
  "$FEDIT"/fedomac-os-*/scripts/install-branding.sh \
    || echo "WARN: branding script failed"
else
  echo "WARN: could not fetch branding"
fi
rm -rf "$FEDIT"

# The branding script puts the first-login layout autostart in /etc/skel,
# so any user Plasma Setup creates later gets it automatically.

# Utanium last and optional: if it fails, the desktop still works.
if curl --fail --location --silent --show-error \
     https://kool-os.github.io/project-utanium/utanium.repo \
     --output /etc/yum.repos.d/utanium.repo; then
  dnf -y install utanium || echo "WARN: utanium install failed"
else
  echo "WARN: could not fetch utanium repo"
fi
%end
