# name: kakoune_stat
# version: 0.1.0
# description: This script provides the functionality to show file status.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: stat [files]
description: show file status.
config_options: []
aliases: []
" stat -params .. %{
  fifo -append -name "*stat*" ls -d -l -h %arg{@}
}
compl stat file
