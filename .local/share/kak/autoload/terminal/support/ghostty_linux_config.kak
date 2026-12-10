# Ghostty
hook global User 'GHOSTTY_PLATFORM=Linux' %{
  set global terminal_command 'ghostty'
  set global terminal_args '+new-window' '--working-directory=.' '-e'
}
