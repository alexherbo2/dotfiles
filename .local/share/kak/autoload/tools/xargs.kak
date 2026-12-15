# name: kakoune_xargs
# version: 0.1.0
# description: This script provides support for the xargs command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: xargs [args]
description: show args.
config_options: []
aliases: []
" xargs -params 1.. %{
  eval -save-regs "a" %{
    new-buffer "*xargs*"
    reg "a" %arg{@}
    exec """a<a-R>"
  }
}
