#!/bin/bash

THEME_DIR="/boot/grub/themes/hacker-theme"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

echo "Installing Hacker GRUB Theme..."

# Create directory
mkdir -p "$THEME_DIR"

# Copy files
cp -r "$SOURCE_DIR"/* "$THEME_DIR/"

# Update GRUB config
if grep -q "GRUB_THEME=" /etc/default/grub; then
  sed -i 's|^GRUB_THEME=.*|GRUB_THEME="/boot/grub/themes/hacker-theme/theme.txt"|' /etc/default/grub
else
  echo 'GRUB_THEME="/boot/grub/themes/hacker-theme/theme.txt"' >> /etc/default/grub
fi

# Update GRUB
echo "Updating GRUB..."
if command -v update-grub &> /dev/null; then
  update-grub
elif command -v grub-mkconfig &> /dev/null; then
  grub-mkconfig -o /boot/grub/grub.cfg
else
  echo "Could not find update-grub or grub-mkconfig. Please update GRUB manually."
fi

echo "Installation complete!"
