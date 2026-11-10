script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_dir="$(cd -- "$script_dir/../.." && pwd)"

if [[ -r /etc/os-release ]] && (
    . /etc/os-release
    [[ "${ID:-}" == nixos ]]
); then
    exec nix-shell "$script_dir/../assets/shell.nix" --pure --run '
        exec lua ./build.lua TARGET=BUILD BIN_TYPE=RELEASE ARCH=X86_64
    '
fi

exec "$project_dir/tools/lua-bin/linux/lua55" \
    "$project_dir/build.lua" \
    TARGET=BUILD \
    BIN_TYPE=RELEASE \
    ARCH=X86_64

