# name: kakoune_chr
# version: 0.1.0
# description: This script provides the functionality to show information about each character in selection.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: []
# doc: yes
# tests: no
def -docstring "
usage: chr
description: show information about each character in selection.
config_options: []
aliases: []
" chr %{
  eval -save-regs "a" %{
    eval -draft %{
      exec "s.<ret>"
      eval -draft %{
        exec ","
        reg a %val{selection} %val{cursor_char_value} %val{cursor_char_value} %val{cursor_char_value}
      }
      eval -draft %{
        try %{
          exec "<a-,>"
          eval -itersel %{
            reg a %reg{a} %val{selection} %val{cursor_char_value} %val{cursor_char_value} %val{cursor_char_value}
          }
        }
      }
    }
    fifo -append -name "*chr*" printf '"%s" (U+%04x) Dec %d Hex %02x\n' %reg{a}
  }
}
