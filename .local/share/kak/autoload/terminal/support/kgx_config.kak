# Console
hook global User 'TERM_PROGRAM=kgx' %{
  set global terminal_command 'kgx'
  set global terminal_args '--working-directory=.' '--'
}
