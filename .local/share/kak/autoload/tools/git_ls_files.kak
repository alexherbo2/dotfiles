def git-ls-files -params .. %{
  set l find_command "git"
  set l find_args "ls-files"
  find %arg{@}
}

compl git-ls-files shell-script-candidates %{
  git ls-files
}
def -hidden git_ls_files_bang -params .. %{
  set l find_command "git"
  set l find_args "ls-files"
  find! %arg{@}
}
compl git_ls_files_bang shell-script-candidates %{
  git ls-files
}
alias g git-ls-files! git_ls_files_bang
