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
    <strong>Masquerade</strong> — operating system that was created out of a desire to create something unique and special, and to learn something new. The main advantage, and also the main disadvantage - this operating system does not try to follow someone else’s path or rules, but instead strives to be as independent as possible.
</p>

## How to build

### Dependencies

You need `Ruby` and `FASM` to compile basic binaries. To create a bootable ISO image you also need `grub-mkrescue`, `grub-mkfont` and `xorriso`. To use `TESTISO` and `TESTELF` targets, you need `qemu-system-x86_64`.

### Building

```sh
git clone https://github.com/childofsorrow08/Masquerade
cd Masquerade
ruby build.rb
```

> [!NOTE]
> You can see [all build options here](docs/BUILDING.md).

## Other documentation

### User-related

### Developer-related

### Modules

- [KERNEL](kernel/README.md) — The heart of this operating system.
- [MQCIC](mqcic/README.md) — Masquerade Compiler and Interpreter Collection, a unified toolchain for developing software for Masquerade OS.
