# kswitch

A small, zero-dependency CLI for switching between bootable kernels in `systemd-boot` — either **once** (next boot only, then back to your default) or **persistently** (changes your default kernel).

It reads live entries from `bootctl list` (never hardcoded kernel lists), displays kernel versions and package install dates from `pacman`, checks Secure Boot signatures via `sbverify`, and ships tab completion for **fish**, **bash**, and **zsh** (so pressing `<Tab>` in kitty or any terminal lists commands and kernels with version & install date).

## Requirements

- Python 3
- `systemd` (`bootctl`)
- Optional: `pacman` (for package version & install date)
- Optional: `sbverify` (from `sbsigntools`, for Secure Boot signature checks)
- Optional: `efibootmgr` (for `kswitch efi ...`)

## Install

```bash
git clone https://github.com/wowyomad/kswitch.git
cd kswitch
./install.sh          # installs bin/kswitch + fish/bash/zsh completions
# or:
./install.sh --link   # symlinks instead of copying
```

Uninstall with `./uninstall.sh`.

## Usage

```bash
kswitch                            # Interactive picker (asks kernel, then one-time vs default)
kswitch help                       # Detailed help (explains commands & pattern matching)
kswitch list [--all]               # Show bootable kernels with version & install date

kswitch sync --dry-run             # Preview registering installed signed kernels in systemd-boot
kswitch sync                       # Create/update managed kswitch-*.conf entries

kswitch next <pattern> [-r]        # Boot matching kernel ONCE (returns to default after)
kswitch default <pattern> [-r]     # Set matching kernel as the persistent default

# Shorthand:
kswitch <pattern>                  # Same as: kswitch default <pattern>
kswitch -n <pattern>               # Same as: kswitch next <pattern>

# Optional UEFI BootNext jump (leaves BootOrder unchanged):
kswitch efi <name|id> [-r]
```

### What is `<pattern>`?

`<pattern>` is **not** a hardcoded option — it's a case-insensitive substring matched against your live `systemd-boot` entries (entry ID, title, kernel path, or version). For example, if `kswitch list` shows `kswitch-linux-cachyos-bore-lto.conf`, then `bore`, `bore-lto`, or the full filename will match it.

## Safety notes

- `kswitch sync` never overwrites unmanaged entries (e.g. `cachyos-eac.conf`). It only manages files it creates (`kswitch-*.conf` marked with `# Managed by kswitch sync`).
- `kswitch sync` strips EAC-only lockdown flags (`lockdown=`, `lsm=`, `module.sig_enforce=`, `sysctl.kernel.kexec_load_disabled=`) from non-EAC entries.
- When Secure Boot is enabled, `kswitch sync` skips unsigned kernels unless `--include-unsigned` is passed.
- Never edits `limine.conf` or GRUB.
- Tab completion never prompts for `sudo` (uses `sudo -n` if cached, then falls back to `~/.cache/kswitch/entries.json` or live `/usr/lib/modules/*/pkgbase` + `pacman -Qi`).

## License

MIT
