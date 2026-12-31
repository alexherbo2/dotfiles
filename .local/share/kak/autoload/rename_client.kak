compl rename-client shell-script-candidates %{
  eval printf '"%s\\n"' "$kak_quoted_opt_friendly_client_names"
}
