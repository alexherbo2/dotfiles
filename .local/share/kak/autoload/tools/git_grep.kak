def git-grep -params 1.. %{
  set l grep_command "git"
  set l grep_args "grep" "-n"
  grep %arg{@}
}

compl git-grep shell-script-candidates %{
  git ls-files
}
def -hidden git_grep_bang -params 1.. %{
  set l grep_command "git"
  set l grep_args "grep" "-n"
  grep! %arg{@}
}
compl git_grep_bang shell-script-candidates %{
  git ls-files
}
alias g git-grep! git_grep_bang
