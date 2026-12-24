def -hidden reverse_selection_contents %{
  eval -save-regs "a" %{
    reg "a"
    eval -itersel %{
      reg "a" %reg{.} %reg{a}
    }
    exec """aR"
  }
}
