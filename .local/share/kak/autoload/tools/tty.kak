# name: kakoune_tty
# version: 0.1.0
# description: This script provides support for the tty command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: tty
description: show the user’s terminal name.
config_options: []
aliases: []
" tty %{
  fifo -name "*tty*" sh -c %{
    tty=$(
      ps -o "tty=" -p "$kak_client_pid" |
      xargs printf "/dev/%s\\n"
    )
    if [ -c "$tty" ]
    then
      printf "%s\\n" "$tty"
      exit 0
    else
      printf "not a tty\\n"
      exit 1
    fi
  }
}
