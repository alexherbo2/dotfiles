# name: kakoune_clipboard_copy
# version: 0.1.0
# description: This script provides the functionality to copy selected text to the system clipboard.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: ["new-buffer"]
# doc: yes
# tests: no
decl -docstring "
clipboard_copy_command: """"
" str clipboard_copy_command ""

decl -docstring "
clipboard_copy_args: []
" str-list clipboard_copy_args

def -docstring "
usage: clipboard-copy
description: copy selected text to the system clipboard.
config_options: [""clipboard_copy_command"", ""clipboard_copy_args""]
aliases: []
" clipboard-copy %{
  exec "y:n<ret><a-P>a<ret><esc><a-_>H<a-|>eval ""$kak_quoted_opt_clipboard_copy_command"" ""$kak_quoted_opt_clipboard_copy_args"" # kak_client_pid<ret>:db<ret>"
}
