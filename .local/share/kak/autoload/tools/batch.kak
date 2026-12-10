# name: kakoune_batch
# version: 0.1.0
# description: This script provides support for the batch command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: batch [options] [command] [args]
description: run batch command.
config_options: []
aliases: []
" batch -params .. %{
  fifo -append -name "*batch*" env "kak_session=%val{session}" "kak_client=%val{client}" batch -e "sh %val{runtime}/assets/editor.sh" %arg{@}
}
compl batch file
