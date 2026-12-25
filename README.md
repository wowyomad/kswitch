# kswitch

A small, zero-dependency CLI for switching between bootable kernels in `systemd-boot` — either **once** (next boot only, then back to your default) or **persistently** (changes your default kernel).

It also includes an optional `kswitch efi <name|id>` command for one-shot UEFI `BootNext` jumps (e.g. Limine or Windows) without modifying your `BootOrder`.

## Why it's safe

- Only wraps `bootctl set-default` / `bootctl set-oneshot` and `efibootmgr --bootnext`.
- Never edits `/boot/efi/loader/entries/*.conf` or `limine.conf`.
- Hides `systemd-boot` `auto-*` entries (like firmware setup) from the kernel picker.

## Requirements

- Python 3
- `systemd` (`bootctl`)
- Optional: `efibootmgr` (for `kswitch efi ...`)
- Optional: `sbverify` (from `sbsigntools`, for Secure Boot signature checks when listing installed kernels)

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
kswitch                  # Interactive picker: choose kernel, then one-time or persistent default
kswitch list             # Show bootable kernels in systemd-boot
kswitch list --all       # Also show auto-* entries and UEFI boot loaders

kswitch bore             # Set persistent default by substring match (bootctl set-default)
kswitch --next bore      # Boot once into matching kernel (bootctl set-oneshot)
kswitch --next bore -r   # Boot once and reboot immediately
kswitch eac              # Switch default back to your EAC kernel

kswitch efi limine -r    # Optional: one-shot reboot into another UEFI loader
```

## License

MIT
