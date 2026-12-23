#!/bin/sh
set -eu

can0_path="$(readlink -f /sys/class/net/can0/device || true)"
can1_path="$(readlink -f /sys/class/net/can1/device || true)"

# Ensure fixed naming: spi1.1 must be can0 and spi1.2 must be can1.
if echo "$can0_path" | grep -q 'spi1\.2$' && echo "$can1_path" | grep -q 'spi1\.1$'; then
	ip link set can0 down || true
	ip link set can1 down || true

	ip link set can0 name can_tmp
	ip link set can1 name can0
	ip link set can_tmp name can1
fi

ip link set can0 down || true
ip link set can1 down || true
ip link set can0 up type can bitrate 500000
ip link set can1 up type can bitrate 500000
