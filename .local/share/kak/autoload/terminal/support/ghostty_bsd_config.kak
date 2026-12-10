# Ghostty
hook global User 'GHOSTTY_PLATFORM=(?:DragonFly|FreeBSD|NetBSD)' %{
  set global terminal_command 'ghostty'
  set global terminal_args '+new-window' '--working-directory=.' '-e'
}
