
# Custom environment
# 1, Prompt ends with "$" and uses ANSI escape sequences so each segment has its own color:
#   user (\u) = bold green, "@" = default, host (\h) = bold cyan, ":" = default,
#   current directory (\w) = bold yellow, "$" = bold red, followed by reset (\e[0m).
#   \[ and \] mark non-printing bytes so Bash calculates prompt width accurately.


export PS1='\[\e[1;32m\]\u\[\e[0m\]@\[\e[1;36m\]\h\[\e[0m\]:\[\e[1;33m\]\w\[\e[1;31m\]$\[\e[0m\] '

# 2, Source the separate ~/.aliases file if it exists as a regular file (-f)
# so all command and navigation shortcuts load into every shell.
if [ -f "$HOME/.aliases" ]; then
    . "$HOME/.aliases"
fi

# 4b, Prepend $HOME/bin to PATH so create_user.sh and delete_user.sh
# can be executed by name from any directory.
export PATH="$HOME/bin:$PATH"
