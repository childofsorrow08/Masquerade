script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_dir="$(cd -- "$script_dir/../.." && pwd)"

if [[ -r /etc/os-release ]] && (
    . /etc/os-release
    [[ "${ID:-}" == nixos ]]
); then
    export project_dir
    exec nix-shell "$script_dir/../assets/shell.nix" --pure --keep project_dir --run '
        exec ruby "$project_dir/build.rb" TARGET=BUILD BIN_TYPE=RELEASE ARCH=X86_64
    '
fi

exec ruby \
    "$project_dir/build.rb" \
    TARGET=BUILD \
    BIN_TYPE=RELEASE \
    ARCH=X86_64

