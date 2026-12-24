# name: kakoune_grep_buffers
# version: 0.1.0
# description: This script provides the functionality to grep buffers.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: []
# doc: no
# tests: no
def grep-buffers -params 1 %{
  eval -save-regs "/" %{
    reg / %arg{1}
    edit -scratch "*grep*"
    xargs %val{buflist}
    exec "<a-K>\A\*grep\*\z<ret>"
    eval -itersel %{
      eval -no-hooks -buffer "%reg{.}" -verbatim -- try %{
        exec "%%s<ret>x<a-s>"
        eval -itersel -save-regs """" %{
          reg """" "%val{bufname}:%val{cursor_line}:%reg{.}"
          exec -buffer "*grep*" "gep"
        }
      }
    }
    db
    exec "gg"
    try %{
      exec "<a-k>\n<ret>d"
    }
  }
}
def -hidden grep_buffers_bang -params 1 %{
  n "*grep*"
  grep-buffers %arg{1}
}
alias g grep-buffers! grep_buffers_bang
