# name: kakoune_text_finder
# version: 0.1.0
# description: This script provides the functionality to quickly find text in the current document.
# authors: ["Mathieu Ablasou <taupiqueur.kanto@gmail.com>"]
# kakoune: 2023-12-12
# license: MIT
# dependencies: []
# doc: no
# tests: no
def open_text_finder %{
  prompt "search:" -menu -shell-script-candidates %{
    kak_response_fifo=$(mktemp -u)
    mkfifo -- "$kak_response_fifo"
    printf 'eval -no-hooks -draft -client "%s" -verbatim write -- "%s"\n' "$kak_client" "$kak_response_fifo" |
    kak -p "$kak_session"
    cat -- "$kak_response_fifo"
    unlink -- "$kak_response_fifo"
  } %{
    eval -save-regs "/" %{
      reg "/" "^\Q%val{text}\E\n"
      exec "genvv<esc>:echo<ret>"
    }
  }
}
