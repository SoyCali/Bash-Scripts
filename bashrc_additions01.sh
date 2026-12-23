#!/bin/bash

MARKER="# Custom environment (appended by setup_environment.sh)"
TARGET_FILE="$HOME/.bashrc"

touch "$TARGET_FILE"

if ! grep -Fq "$MARKER" "$TARGET_FILE"; then
    cat << 'EOF' >> "$TARGET_FILE"

# Custom environment
# 1. Prompt ends with "$" and uses ANSI escape sequences so the prompt and shell text have distinct colors:
#   user (\u) = bold magenta (\e[1;35m), "@" = light gray (\e[0;37m), host (\h) = bold blue (\e[1;34m), ":" = light gray (\e[0;37m), current dir (\w) = bold cyan (\e[1;36m), "$" = bold green (\e[1;32m), typed shell text = yellow (\e[0;33m)

export PS1='\[\e[1;35m\]\u\[\e[0;37m\]@\[\e[1;34m\]\h\[\e[0;37m\]:\[\e[1;36m\]\w\[\e[1;32m\]$\[\e[0;33m\] '


# 2. Source the separate ~/.aliases file if it exists as a regular file (-f)
if [ -f "$HOME/.aliases" ]; then
    . "$HOME/.aliases"
fi
EOF
    echo "Added custom environment to $TARGET_FILE."
else
    echo "Custom environment is already in $TARGET_FILE."
fi

# 2. Ensure login shells also source ~/.bashrc
touch "$PROFILE"
if ! grep -Fq '. "$HOME/.bashrc"' "$PROFILE" && ! grep -Fq 'source ~/.bashrc' "$PROFILE"; then
    cat << 'EOF' >> "$PROFILE"

# Load ~/.bashrc for login shells
if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
EOF
fi
