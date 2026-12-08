hook g ClientCreate ".*" %{
  trigger-user-hook "TTY_PLATFORM=%opt{platform_name}"
}
