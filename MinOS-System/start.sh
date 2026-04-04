#!/bin/bash
echo "🔥 Starting MinOS build..."

sudo apt update

echo "📦 Installing base system..."
sudo apt install -y debootstrap xorg gnome-shell gdm3 ubuntu-standard

echo "📁 Creating system root..."
sudo debootstrap --arch=amd64 focal rootfs http://archive.ubuntu.com/ubuntu/

echo "⚙️ Entering system..."
sudo chroot rootfs /bin/bash -c "
apt update
apt install -y ubuntu-desktop gnome-shell gdm3
"

echo "✅ MinOS with GNOME installed!"

