# name: kakoune_sort
# version: 0.1.0
# description: This script provides support for the sort command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["new-buffer"]
# doc: yes
# tests: no
def -docstring "
usage: sort [options]
description: sort selection contents.
config_options: []
aliases: []
" sort -params .. %{
  eval -save-regs "a" %{
    reg "a" %arg{@}
    exec "y:n<ret><a-P>a<c-v><c-@><esc><a-_>|sort -z <c-r><a-a><ret>S\x00<ret>y:db<ret>R"
  }
}
