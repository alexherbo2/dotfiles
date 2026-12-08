hook g User "TTY_PLATFORM=Linux" %{
  set g tty "/proc/%val{client_pid}/fd/0"
}
