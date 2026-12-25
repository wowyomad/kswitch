# Fish completion for kswitch

complete -c kswitch -f

# Top-level commands + live kernel entries
complete -c kswitch -n "__fish_use_subcommand" -a "(kswitch __complete commands)"
complete -c kswitch -n "__fish_use_subcommand" -a "(kswitch __complete kernels)"

# Kernel completion after next / default
complete -c kswitch -n "__fish_seen_subcommand_from next default" -a "(kswitch __complete kernels)"

# UEFI loader completion after efi
complete -c kswitch -n "__fish_seen_subcommand_from efi loader" -a "(kswitch __complete efi)"

# Help topics
complete -c kswitch -n "__fish_seen_subcommand_from help" -a "sync"

# Flags
complete -c kswitch -s n -l next -l oneshot -d "Boot selected kernel once (returns to default after)"
complete -c kswitch -s d -l default -d "Set selected kernel as persistent default"
complete -c kswitch -s r -l reboot -d "Reboot immediately after switching"
complete -c kswitch -s a -l all -d "With list: also show auto-* items and UEFI loaders"
complete -c kswitch -l dry-run -d "With sync: preview changes without writing"
complete -c kswitch -l include-unsigned -d "With sync: include unsigned kernels under Secure Boot"
complete -c kswitch -l no-sudo -d "With list: do not prompt for sudo"
complete -c kswitch -s h -l help -d "Show detailed help"
