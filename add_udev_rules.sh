#!/bin/bash

# Note that you need to run this script as the root user.

cat <<EOF >/etc/udev/rules.d/20-hw1.rules
# HW.1, Nano
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2581", ATTRS{idProduct}=="1b7c|2b7c|3b7c|4b7c", TAG+="uaccess"

# Blue, NanoS, Aramis, HW.2, Nano X, NanoSP, Stax, Ledger Test
SUBSYSTEMS=="usb", ATTRS{idVendor}=="2c97", TAG+="uaccess"

# Same, but with hidraw-based library (instead of libusb)
KERNEL=="hidraw*", ATTRS{idVendor}=="2c97", MODE="0660", TAG+="uaccess"
EOF

cat <<EOF >/etc/udev/rules.d/70-nzxt-kraken.rules
SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="1e71", ATTR{idProduct}=="300e", TAG+="uaccess"
EOF

cat <<EOF >/etc/udev/rules.d/99-keychron.rules
KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0810", MODE="0660", TAG+="uaccess"
EOF

udevadm control --reload-rules
udevadm trigger
