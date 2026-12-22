def -hidden reverse_selection_contents %{
  exec ':reg """"; eval -itersel ''reg """" %reg{.} %reg{"}''<ret>R'
}
