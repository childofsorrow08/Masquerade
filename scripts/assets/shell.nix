{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
    packages = with pkgs; [
        lua

        grub2
        mtools
        xorriso
    ];
}
