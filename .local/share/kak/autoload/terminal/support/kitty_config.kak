# Kitty
hook global User 'TERM=xterm-kitty' %{
  set global terminal_command 'sh'
  set global terminal_args '-c' %{
    exec 'kitten' '@' "--to=$kak_client_env_KITTY_LISTEN_ON" 'launch' "--match=window_id:$kak_client_env_KITTY_WINDOW_ID" '--type=os-window' "--cwd=$PWD" '--' "$@"
  } '--'
}
