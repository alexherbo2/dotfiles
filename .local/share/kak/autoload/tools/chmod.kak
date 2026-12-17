# name: kakoune_chmod
# version: 0.1.0
# description: This script provides support for the chmod command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: chmod [mode]
description: change the file mode.
config_options: []
aliases: []
" chmod -params 1 %{
  eval %sh{
    chmod -- "$1" "$kak_buffile" ||
    echo "abort 'chmod' '$?'"
  }
}
