set -add g clipboard_providers "terminal"
hook g GlobalSetOption "clipboard_provider=terminal" %{
  set g clipboard_copy_command "sh"
  set g clipboard_copy_args "-c" %{
    tty=$(
      ps -o "tty=" -p "$kak_client_pid" |
      xargs printf "/dev/%s\\n"
    )
    if [ -c "$tty" ]
    then
      { printf "\\033]52;c;"; base64; printf "\\a"; } > "$tty"
    else
      printf "Cannot set the terminal clipboard content: No controlling terminal for %d.\\n" "$kak_client_pid" >&2
      exit 1
    fi
  }
}
