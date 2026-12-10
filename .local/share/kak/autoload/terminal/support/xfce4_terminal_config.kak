# Xfce4 Terminal
hook global User 'KAKOUNE_TERM_PROGRAM=xfce4-terminal' %{
  set global terminal_command 'xfce4-terminal'
  set global terminal_args '--window' '-x'
}
