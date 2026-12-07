vwhich() {
  nvim "$(which "$1")"
}

compdef _path_commands vwhich
