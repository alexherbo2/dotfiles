# name: kakoune_git
# version: 0.1.0
# description: This script provides support for the git command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: git [options] [command] [args]
description: run git command.
config_options: []
aliases: []
" git -params .. %{
  fifo -append -name "*git*" env "kak_session=%val{session}" "kak_client=%val{client}" git -c "core.editor=sh %val{runtime}/assets/editor.sh" %arg{@}
}
compl git file
