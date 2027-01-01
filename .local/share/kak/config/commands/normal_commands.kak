map -docstring 'move cursor visual line down' global normal 'j' 'gd'
map -docstring 'move cursor visual line up' global normal 'k' 'gu'
map -docstring 'extend cursor visual line down' global normal 'J' 'Gd'
map -docstring 'extend cursor visual line up' global normal 'K' 'Gu'
map -docstring 'select previous search match' global normal N '<a-n>'
map -docstring 'extend selected text to line begin' global normal <a-h> '<a-:><a-;><a-H>'
map -docstring 'extend selected text to line end' global normal <a-l> '<a-:><a-L>'
map -docstring 'extend selected text to line begin' global normal <home> '<a-:><a-;><a-H>'
map -docstring 'extend selected text to line end' global normal <end> '<a-:><a-L>'
map -docstring 'search backward for {pattern}' global normal ? '<a-/>'
map -docstring 'search backward for {char}' global normal F <a-f>
map -docstring 'search backward ’til {char}' global normal T <a-t>
map -docstring 'select whole lines' global normal X x
map -docstring 'copy selected lines down' global normal D ':copy_selected_lines_down %val{count}<ret>'
map -docstring 'move selected lines down' global normal <a-D> ':move_selected_lines_down %val{count}<ret>'
map -docstring 'enter letter case mode' global normal ~ ':enter_letter_case_mode<ret>'
map -docstring 'enter extend mode' global normal v ':enter_extend_mode<ret>'
map -docstring 'enter match mode' global normal m ':enter_match_mode<ret>'
map -docstring 'enter unimpaired left mode' global normal '[' ':enter_unimpaired_left_mode<ret>'
map -docstring 'enter unimpaired right mode' global normal ']' ':enter_unimpaired_right_mode<ret>'
map -docstring 'enter sticky unimpaired left mode' global normal '{' ':enter_sticky_unimpaired_left_mode<ret>'
map -docstring 'enter sticky unimpaired right mode' global normal '}' ':enter_sticky_unimpaired_right_mode<ret>'
map -docstring 'save selections in append mode' global normal Y '<a-Z>a'
map -docstring 'select_highlights' global normal <a-%> ':select_highlights<ret>'
map -docstring 'iterate next selection' global normal <c-n> ':iterate_next_selection %val{register} %val{count}<ret>'
map -docstring 'iterate previous selection' global normal <c-p> ':iterate_previous_selection %val{register} %val{count}<ret>'
map -docstring 'toggle_comments_with_config' global normal '#' ':toggle_comments_with_config<ret>'
map -docstring 'select whole lines or extend line down' global normal x ':select_whole_lines_or_extend_line_down<ret>'
map -docstring 'keep primary selection and collapse selections' global normal <esc> ',;<esc>'
map -docstring 'enter command mode' global normal <ret> :
map -docstring 'select visual block' global normal <c-v> ':select_visual_block<ret>'
map -docstring "execute next key as alt key" global normal "'" ":execute_next_key_as_alt_key<ret>"
map global normal G ''
map -docstring 'quit current client' g n <c-q> ':quit<ret>'
map -docstring 'delete current buffer' g n <c-w> ':delete-buffer<ret>'
map -docstring 'save current buffer to its file' g n <c-s> ':write<ret>'
map -docstring 'goto last accessed buffer' g n <c-a> 'ga'
map -docstring "scroll down" g n <c-e> "vj"
map -docstring "scroll up" g n <c-y> "vk"
map -docstring "save position in jump list" g n <c-x> "<c-s>"
