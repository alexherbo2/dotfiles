# name: kakoune_unimpaired_mode
# version: 0.1.0
# description: This script provides Vim-like unimpaired mappings.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: []
# doc: yes
# tests: no
declare-user-mode unimpaired_left

define-command enter_unimpaired_left_mode %{
  enter-user-mode unimpaired_left
}

define-command enter_sticky_unimpaired_left_mode %{
  enter-user-mode -lock unimpaired_left
}

map -docstring 'disable clippy' global unimpaired_left @ ':disable_clippy<ret>'
map -docstring 'disable terminal overrides' global unimpaired_left $ ':disable_terminal_overrides<ret>'
map -docstring 'hide matching brackets' global unimpaired_left m ':hide_matching_brackets<ret>'
map -docstring 'hide line numbers' global unimpaired_left l ':hide_line_numbers<ret>'
map -docstring 'hide rulers' global unimpaired_left R ':hide_rulers<ret>'
map -docstring 'hide search highlights' global unimpaired_left / ':hide_search_highlights<ret>'
map -docstring 'hide selected text highlights' global unimpaired_left s ':hide_selected_text_highlights<ret>'
map -docstring 'hide non ascii character highlights' global unimpaired_left C ':hide_non_ascii_character_highlights<ret>'
map -docstring 'hide whitespace highlights' global unimpaired_left W ':hide_whitespace_highlights<ret>'
map -docstring 'hide hex color code highlights' global unimpaired_left x ':hide_hex_color_code_highlights<ret>'
map -docstring 'hide whitespace characters' global unimpaired_left w ':hide_whitespace_characters<ret>'
map -docstring 'disable read-only mode' global unimpaired_left r ':disable_readonly_mode<ret>'
map -docstring 'disable soft-wrap' global unimpaired_left <tab> ':disable_soft_wrap<ret>'
map -docstring "move selection face backward" global unimpaired_left ";" "<a-:><a-;>"
map -docstring 'add new line above selected text' global unimpaired_left <space> <a-O>
map -docstring 'copy selection line up' global unimpaired_left c <a-C>
map -docstring 'copy selected lines up' global unimpaired_left d ':copy_selected_lines_up %val{count}<ret>'
map -docstring 'move selected lines up' global unimpaired_left D ':move_selected_lines_up %val{count}<ret>'
map -docstring 'jump backward in jump list' global unimpaired_left j '<c-o>'
map -docstring 'enter sticky unimpaired left mode' global unimpaired_left [ ':enter_sticky_unimpaired_left_mode<ret>'
map -docstring 'enter sticky unimpaired right mode' global unimpaired_left ] ':enter_sticky_unimpaired_right_mode<ret>'
map -docstring 'jump to previous buffer' global unimpaired_left b ':buffer-previous<ret>'
map -docstring 'jump to previous file in directory' global unimpaired_left n ':jump_to_previous_file_or_directory<ret>'
map -docstring 'jump to previous reference' global unimpaired_left g ':jump_to_previous_reference<ret>'
map -docstring 'jump to previous file match' global unimpaired_left f ':jump_to_previous_file_match<ret>'
