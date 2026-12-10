# QTerminal
hook global User 'KAKOUNE_TERM_PROGRAM=qterminal' %{
  set global terminal_command 'qterminal'
  set global terminal_args '-w' '.' '-e'
}
