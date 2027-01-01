map -docstring 'enter command mode' global user <space> :
map -docstring 'convert selected dates to ISO 8601' global user d ':convert_selected_dates_to_iso_8601<ret>'
map -docstring 'convert selected text to ASCII' global user @ ':convert_selected_text_to_ascii<ret>'
map -docstring 'get character info' global user u ':get_character_info<ret>'
map -docstring 'open file explorer' global user e ':explore-file-directory<ret>'
map -docstring "open files in the user’s preferred application" global user o ":enter_open_mode<ret>"
map -docstring 'find files' global user f ':find!<ret>'
map -docstring 'show changed files' global user g ':git-status<ret>'
map -docstring 'list buffers' global user b ':list-buffers<ret>'
map -docstring 'open global search prompt' global user / ':open_global_search_prompt<ret>'
map -docstring 'open document symbol picker' global user s ':open_document_symbol_picker<ret>'
map -docstring 'open workspace symbol picker' global user S ':open_workspace_symbol_picker<ret>'
map -docstring 'show definition preview hover' global user k ':show_definition_preview_hover<ret>'
map -docstring 'enter lsp mode' global user l ':enter_lsp_mode<ret>'
map -docstring 'yank selected text to the terminal clipboard' global user y ':yank_selected_text_to_terminal_clipboard<ret>'
map -docstring 'open goto line prompt' global user G ':open_goto_line_prompt<ret>'
map -docstring 'open text highlighter prompt' global user '*' ':open_text_highlighter_prompt<ret>'
map -docstring "open text finder" g u <space> ":open_text_finder<ret>"
map -docstring "copy selected text to the system clipboard" g u y ":clipboard-copy<ret>"
map -docstring "evaluate selected text with the bc utility" g u = ":bc<ret>"
