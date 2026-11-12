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

Install `Ruby 3.1` or newer

```sh
    git clone https://github.com/childofsorrow08/Masquerade.git
    cd Masquerade
    ruby build.rb
```

To build an x86_64 debug kernel:

```sh
    ruby build.rb TARGET=BUILD ARCH=X86_64 BIN_TYPE=DEBUG
```

> [!WARNING]
> Packaging requires `grub`, `mtools` and `xorriso`.

You can also use one of the build scripts in `scripts/build`:

| Build | Windows | Linux |
| --- | --- | --- |
| x86 Release | `windows_build_release_86.bat` | `linux_build_release_86.sh` |
| x86 Debug | `windows_build_debug_86.bat` | `linux_build_debug_86.sh` |
| x86_64 Release | `windows_build_release_64.bat` | `linux_build_release_64.sh` |
| x86_64 Debug | `windows_build_debug_64.bat` | `linux_build_debug_64.sh` |

> [!TIP]
> If you're as crazy as I am, you can test the kernels directly from your Linux boot menu. Run `scripts/install.sh` to install them into `/boot`, then add the bootloader entries manually. I recommend GRUB with Multiboot2. Other bootloaders are untested, and Multiboot1 is unsupported.

## AI / Machine Learning

I do not consent to this repository, its source code, documentation,
or other contents being used as training data for generative AI or
machine-learning models.

Please do not use this project for model training, fine-tuning,
dataset construction, or similar purposes.

## Docs
