hook g User "TTY_PLATFORM=(?:DragonFly|FreeBSD|NetBSD)" %{
  set g tty %sh{
    ps -o "tty=" -p "$kak_client_pid" |
    xargs printf "/dev/%s\\n"
  }
}
