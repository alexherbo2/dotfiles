def rg -params 1.. %{
  set l grep_command "rg"
  set l grep_args "-." "-H" "-n"
  grep %arg{@}
}

compl rg file
def -hidden rg_bang -params 1.. %{
  set l grep_command "rg"
  set l grep_args "-." "-H" "-n"
  grep! %arg{@}
}
compl rg_bang file
alias g rg! rg_bang
