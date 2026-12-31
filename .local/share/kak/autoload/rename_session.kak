compl rename-session shell-script-candidates %{
  eval printf '"%s\\n"' "$kak_quoted_opt_friendly_session_names"
}
