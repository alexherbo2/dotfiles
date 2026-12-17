# name: kakoune_chown
# version: 0.1.0
# description: This script provides support for the chown command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: chown [owner:group]
description: change the file ownership.
config_options: []
aliases: []
" chown -params 1 %{
  eval %sh{
    chown -- "$1" "$kak_buffile" ||
    echo "abort 'chown' '$?'"
  }
}
