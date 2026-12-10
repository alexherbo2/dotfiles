# name: kakoune_du
# version: 0.1.0
# description: This script provides the functionality to estimate file space usage.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: du [files]
description: estimate file space usage.
config_options: []
aliases: []
" du -params .. %{
  fifo -append -name "*du*" du -s -h %arg{@}
}
compl du file
