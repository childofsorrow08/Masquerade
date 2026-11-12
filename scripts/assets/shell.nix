{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
    packages = with pkgs; [
        ruby

        grub2
        mtools
        xorriso
    ];
}
