<!-- --------------------------------------------------- -->
<!-- Only used if you use markdownlint VS Code extension -->

<!-- markdownlint-disable no-inline-html -->
<!-- --------------------------------------------------- -->

<h1 align="center">
    MASQUERADE
</h1>

<p align="center">
  <a href="LICENSE">
    <img
      src="https://img.shields.io/badge/license-MIT-30363d?style=for-the-badge&labelColor=161b22&logo=opensourceinitiative&logoColor=c9d1d9"
      alt="License: MIT">
  </a>
</p>

<hr>

<p align="center">
    <strong>Masquerade</strong> — an operating system born from a desire to write my own kernel, which gradually grew into an ambition to build something special with care and passion.
</p>

## Building

Clone the repository:

```sh
git clone https://github.com/childofsorrow08/Masquerade.git
```

Then run the appropriate build script from the `scripts/build` directory:

| Build | Windows | Linux |
| --- | --- | --- |
| x86 Release | `windows_build_release_86.bat` | `linux_build_release_86.sh` |
| x86 Debug | `windows_build_debug_86.bat` | `linux_build_debug_86.sh` |
| x86_64 Release | `windows_build_release_64.bat` | `linux_build_release_64.sh` |
| x86_64 Debug | `windows_build_debug_64.bat` | `linux_build_debug_64.sh` |

> [!TIP]
> These scripts only compile the project's module binaries, but do not package them into an `.iso` image.
> To create a bootable GRUB ISO, run Lua with `TARGET=PACKAGE`:
>
> ```sh
> lua build.lua TARGET=PACKAGE ARCH=X86 BIN_TYPE=DEBUG
> ```
>
> Use `ARCH=X86_64` or `BIN_TYPE=RELEASE` for other variants.
>
> Packaging requires `grub` and `xorriso`.

<!-- This is an HTML comment -->
<!-- https://github.com/DavidAnson/markdownlint/blob/v0.41.1/doc/md028.md -->

> [!TIP]
> If you're as crazy as I am, you can install the kernels into your `/boot` directory (if you're using Linux) to test them using your bootloader by running this script: `scripts/install.sh`. I recommend GRUB and Multiboot2. Behavior with other bootloaders hasn't been tested, and Multiboot1 is currently not supported. You still need to add bootloader entries by yourself.

## AI / Machine Learning

I do not consent to this repository, its source code, documentation,
or other contents being used as training data for generative AI or
machine-learning models.

Please do not use this project for model training, fine-tuning,
dataset construction, or similar purposes.

## Docs
