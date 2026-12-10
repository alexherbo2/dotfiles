decl str terminal_command xterm
decl str-list terminal_args -e

def terminal -params .. %{
  nohup %opt{terminal_command} %opt{terminal_args} %arg{@}
}

compl terminal shell
