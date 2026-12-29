# name: kakoune_bc
# version: 0.1.0
# description: This script provides support for the bc command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["new-buffer"]
# doc: yes
# tests: no
def -docstring "
usage: bc [options]
description: evaluate selected text with the bc utility.
config_options: []
aliases: []
" bc -params .. %{
  eval -save-regs "a" %{
    reg "a" %arg{@}
    exec "|bc <c-r><a-a><ret>"
  }
}
