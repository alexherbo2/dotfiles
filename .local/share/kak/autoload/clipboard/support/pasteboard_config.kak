set -add g clipboard_providers "pasteboard"
hook g GlobalSetOption "clipboard_provider=pasteboard" %{
  set g clipboard_copy_command "pbcopy"
  set g clipboard_copy_args
}
