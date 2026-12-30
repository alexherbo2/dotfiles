def fd -params .. %{
  set l find_command "fd"
  set l find_args "-H" "-t" "file"
  find %arg{@}
}

compl fd file
def -hidden fd_bang -params .. %{
  set l find_command "fd"
  set l find_args "-H" "-t" "file"
  find! %arg{@}
}
compl fd_bang file
alias g fd! fd_bang
