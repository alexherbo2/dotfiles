# name: kakoune_clipboard_provider
# version: 0.1.0
# description: This script provides support for clipboard integration.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["buffer_str"]
# doc: yes
# tests: no
decl -docstring "
clipboard_provider: """"
" str clipboard_provider ""

def -docstring "
usage: show-clipboard-provider
description: show the clipboard provider name.
config_options: []
aliases: []
" show-clipboard-provider %{
  buffer_str "*clipboard_provider*" %opt{clipboard_provider}
}
