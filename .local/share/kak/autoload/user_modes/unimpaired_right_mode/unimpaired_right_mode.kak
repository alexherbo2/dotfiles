# name: kakoune_unimpaired_mode
# version: 0.1.0
# description: This script provides Vim-like unimpaired mappings.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: []
# doc: yes
# tests: no
declare-user-mode unimpaired_right

define-command enter_unimpaired_right_mode %{
  enter-user-mode unimpaired_right
}

define-command enter_sticky_unimpaired_right_mode %{
  enter-user-mode -lock unimpaired_right
}

map -docstring 'enable clippy' global unimpaired_right @ ':enable_clippy<ret>'
map -docstring 'enable terminal overrides' global unimpaired_right $ ':enable_terminal_overrides<ret>'
map -docstring 'show matching brackets' global unimpaired_right m ':show_matching_brackets<ret>'
map -docstring 'show line numbers' global unimpaired_right l ':show_line_numbers<ret>'
map -docstring 'show rulers' global unimpaired_right R ':show_rulers<ret>'
map -docstring 'show search highlights' global unimpaired_right / ':show_search_highlights<ret>'
map -docstring 'show selected text highlights' global unimpaired_right s ':show_selected_text_highlights<ret>'
map -docstring 'show non ascii character highlights' global unimpaired_right C ':show_non_ascii_character_highlights<ret>'
map -docstring 'show whitespace highlights' global unimpaired_right W ':show_whitespace_highlights<ret>'
map -docstring 'show hex color code highlights' global unimpaired_right x ':show_hex_color_code_highlights<ret>'
map -docstring 'show whitespace characters' global unimpaired_right w ':show_whitespace_characters<ret>'
map -docstring 'enable read-only mode' global unimpaired_right r ':enable_readonly_mode<ret>'
map -docstring 'enable soft-wrap mode' global unimpaired_right <tab> ':enable_soft_wrap<ret>'
map -docstring "move selection face forward" global unimpaired_right ";" "<a-:>"
map -docstring 'add new line below selected text' global unimpaired_right <space> <a-o>
map -docstring 'copy selection line down' global unimpaired_right c C
map -docstring 'copy selected lines down' global unimpaired_right d ':copy_selected_lines_down %val{count}<ret>'
map -docstring 'move selected lines down' global unimpaired_right D ':move_selected_lines_down %val{count}<ret>'
map -docstring 'jump forward in jump list' global unimpaired_right j '<c-i>'
map -docstring 'enter sticky unimpaired left mode' global unimpaired_right [ ':enter_sticky_unimpaired_left_mode<ret>'
map -docstring 'enter sticky unimpaired right mode' global unimpaired_right ] ':enter_sticky_unimpaired_right_mode<ret>'
map -docstring 'jump to next buffer' global unimpaired_right b ':buffer-next<ret>'
map -docstring 'jump to next file in directory' global unimpaired_right n ':jump_to_next_file_or_directory<ret>'
map -docstring 'jump to next reference' global unimpaired_right g ':jump_to_next_reference<ret>'
map -docstring 'jump to next file match' global unimpaired_right f ':jump_to_next_file_match<ret>'
