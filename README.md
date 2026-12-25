# kswitch

CLI to switch `systemd-boot` kernels (one-time or persistent default), with `fish`/`bash`/`zsh` tab completion.

## Install

```bash
git clone https://github.com/wowyomad/kswitch.git
cd kswitch
./install.sh          # or ./install.sh --link
```

Uninstall: `./uninstall.sh`

Requires Python 3 and `bootctl`. Optional: `pacman` (versions/install dates), `sbverify` (Secure Boot checks), `efibootmgr` (`efi` subcommand).

## Usage

```bash
kswitch                        # interactive picker
kswitch list [--all]           # list bootable kernels
kswitch sync [--dry-run]       # add signed ESP kernels to systemd-boot
kswitch next <pattern> [-r]    # next boot only
kswitch default <pattern> [-r] # persistent default
kswitch efi <name|id> [-r]     # one-shot UEFI BootNext
kswitch help [sync]
```

`<pattern>` is a substring match against live `systemd-boot` entries (e.g. `bore`, `eac`).

`sync` only manages `kswitch-*.conf` entries, leaves unmanaged entries untouched, strips EAC lockdown flags from non-EAC entries, and skips unsigned kernels under Secure Boot unless `--include-unsigned` is passed.

## License

MIT
