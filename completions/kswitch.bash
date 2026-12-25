# Bash completion for kswitch

_kswitch_completions() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"

  case "$prev" in
    next|default)
      local kernels
      kernels="$(kswitch __complete kernels 2>/dev/null | cut -f1)"
      COMPREPLY=( $(compgen -W "$kernels" -- "$cur") )
      return 0
      ;;
    efi|loader)
      local efi
      efi="$(kswitch __complete efi 2>/dev/null | cut -f1)"
      COMPREPLY=( $(compgen -W "$efi" -- "$cur") )
      return 0
      ;;
    help)
      COMPREPLY=( $(compgen -W "sync" -- "$cur") )
      return 0
      ;;
  esac

  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "-n --next --oneshot -d --default -r --reboot -a --all --dry-run --include-unsigned --no-sudo -h --help" -- "$cur") )
    return 0
  fi

  local cmds kernels
  cmds="$(kswitch __complete commands 2>/dev/null | cut -f1)"
  kernels="$(kswitch __complete kernels 2>/dev/null | cut -f1)"
  COMPREPLY=( $(compgen -W "$cmds $kernels" -- "$cur") )
}

complete -F _kswitch_completions kswitch
