# name: kakoune_pwd
# version: 0.1.0
# description: This script provides support for the pwd command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: pwd [options]
description: show the current working directory name.
config_options: []
aliases: []
" pwd -params .. %{
  fifo -name "*pwd*" pwd %arg{@}
}
