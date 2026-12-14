def yank_selected_text_to_terminal_clipboard %{
  exec 'y:new-buffer<ret><a-R>a<ret><esc><a-_>H<a-|>tty=$(ps -o "tty=" -p "$kak_client_pid" | xargs printf "/dev/%s\\n"); { printf ''\033]52;c;''; base64; printf ''\a''; } <gt> "$tty"<ret>:db<ret>'
}

alias global yank yank_selected_text_to_terminal_clipboard
