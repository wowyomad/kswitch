# kswitch

A small, zero-dependency CLI for switching between installed kernels under `systemd-boot` and jumping once into other UEFI bootloaders via `BootNext` (e.g. switching between `linux-cachyos-eac` for Easy Anti-Cheat and `linux-cachyos-bore-lto` / `linux-cachyos`, or booting Limine/Windows for one reboot).

## Why it's safe

- Only wraps `bootctl set-default` / `bootctl set-oneshot` and `efibootmgr --bootnext`.
- Never edits `/boot/efi/loader/entries/*.conf` directly.
- Never touches `limine.conf` (important if `ENABLE_ENROLL_LIMINE_CONFIG=yes` is enabled).
- Shows each installed kernel's Secure Boot signature status via `sbverify` so unsigned kernels stand out immediately.

## Requirements

- Python 3
- `systemd` (`bootctl`)
- Optional: `efibootmgr` (for `kswitch efi ...`)
- Optional: `sbverify` (from `sbsigntools`, for Secure Boot signature checks)

## Install

```bash
git clone https://github.com/wowyomad/kswitch.git
cd kswitch
./install.sh          # copies bin/kswitch to ~/.local/bin/kswitch
# or:
./install.sh --link   # symlinks ~/.local/bin/kswitch to this repo
```

Uninstall with `./uninstall.sh`.

## Usage

```bash
kswitch                  # Interactive picker for systemd-boot entries
kswitch list             # Show running kernel, systemd-boot entries, signatures, UEFI loaders
kswitch list --no-sudo   # Skip sudo prompt (shows kernel signatures and UEFI loaders only)

kswitch bore             # Set persistent default by substring match (bootctl set-default)
kswitch --next bore -r   # Boot once into matching entry and reboot (bootctl set-oneshot)
kswitch eac              # Switch back to your EAC kernel entry

kswitch efi limine -r    # One-shot reboot into Limine (keeps UEFI BootOrder unchanged)
kswitch efi windows -r   # One-shot reboot into Windows Boot Manager
kswitch efi 0000         # One-shot reboot by 4-digit UEFI boot entry ID
```

## Notes

- Because `/boot/efi` is typically mounted `0700` (root-only), `kswitch` automatically invokes `sudo` for `bootctl list`, `bootctl set-*`, and `efibootmgr --bootnext`.
- If a substring matches multiple entries, `kswitch` refuses to guess and prints the matching candidates.
- `kswitch efi` sets UEFI `BootNext` only, leaving your permanent `BootOrder` untouched.

## License

MIT
