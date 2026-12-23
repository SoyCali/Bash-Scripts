#!/bin/bash

MARKER="# Custom environment (appended by setup_environment.sh)"
TARGET_FILE="$HOME/.bashrc"

touch "$TARGET_FILE"

if ! grep -Fq "$MARKER" "$TARGET_FILE"; then
    cat << 'EOF' >> "$TARGET_FILE"

# Custom environment
# 1, Prompt ends with "$" and uses ANSI escape sequences so each segment has its own color
#   user (\u) = green, "@" = default, host (\h) = cyan, ":" = default, current dir (\w) = yellow, "$" = red, reset (\e[0m)

export PS1='\[\e[1;32m\]\u\[\e[0m\]@\[\e[1;36m\]\h\[\e[0m\]:\[\e[1;33m\]\w\[\e[1;31m\]$\[\e[0m\] '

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
