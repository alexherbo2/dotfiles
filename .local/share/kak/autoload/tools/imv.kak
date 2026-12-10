# name: kakoune_imv
# version: 0.1.0
# description: This script provides support for the imv command-line utility.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["fifo"]
# doc: yes
# tests: no
def -docstring "
usage: imv [options] [command] [args]
description: run imv command.
config_options: []
aliases: []
" imv -params .. %{
  batch -f 'iconv -f "UTF-8" -t "ASCII//TRANSLIT//IGNORE"' -f 'tr "A-Z" "a-z"' -f 'tr -s " ''" "-"' -f 'tr -d "!,?"' -p ":" -M 'mkdir -vp -- "$(dirname -- "$2")" && mv -vi -- "$1" "$2"' -d "rm -vi --" %arg{@}
}
compl imv file
