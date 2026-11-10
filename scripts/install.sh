#!/usr/bin/env bash

# This script installs all kernel
# .elf files into /boot directory
#
# needed by me to test it on the
# real hardware via GRUB
#
# You still need to add bootloader entries by yourself.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_dir="$(cd -- "$script_dir/.." && pwd)"
boot_dir="${1:-/boot}"

if (( $# > 1 )); then
    echo "Usage: $0 [boot-directory]" >&2
    exit 1
fi

cd -- "$project_dir"

# x64 kernel doesn't work yet
# bash "$script_dir/build/linux_build_debug_64.sh"
# bash "$script_dir/build/linux_build_release_64.sh"
bash "$script_dir/build/linux_build_debug_86.sh"
bash "$script_dir/build/linux_build_release_86.sh"

install_command=(install)
if [[ ! -w "$boot_dir" && $EUID -ne 0 ]]; then
    install_command=(sudo install)
fi

# "${install_command[@]}" -m 0644 \
#     kernel/build/x86_64bin-debug/kernel.elf "$boot_dir/masquerade64debug.elf"
# "${install_command[@]}" -m 0644 \
#     kernel/build/x86_64bin-release/kernel.elf "$boot_dir/masquerade64release.elf"
"${install_command[@]}" -m 0644 \
    kernel/build/x86bin-debug/kernel.elf "$boot_dir/masquerade86debug.elf"
"${install_command[@]}" -m 0644 \
    kernel/build/x86bin-release/kernel.elf "$boot_dir/masquerade86release.elf"

echo "[INFO] All four kernels installed in $boot_dir"
