
# Run with:  . ./setup_environment.sh   (or run  source "$HOME/.bashrc"  after ./setup_environment.sh)
DIR="$(cd "$(dirname "$0")" && pwd)"

# 4a Create the bin directory under $HOME (/root/bin when run as root),
# install the separate ~/.aliases file, move both user scripts into bin,
# and mark all .sh scripts in bin as executable.
mkdir -p "$HOME/bin"
cp "$DIR/aliases" "$HOME/.aliases"
mv -f "$DIR/create_user.sh" "$DIR/delete_user.sh" "$HOME/bin/" 2>/dev/null
chmod +x "$HOME/bin/"*.sh


# 1,2,4b Append bashrc_additions.sh to ~/.bashrc once
MARKER="Custom environment (appended by setup_environment.sh)"
touch "$HOME/.bashrc"
if ! grep -q "$MARKER" "$HOME/.bashrc"; then
    cat "$DIR/bashrc_additions.sh" >> "$HOME/.bashrc"
fi

# Ensure new login shells also load ~/.bashrc (which sets PS1, aliases, and PATH).
# Bash reads ~/.bash_profile, ~/.bash_login, then ~/.profile and stops at the first file found.
PROFILE_FILE="$HOME/.profile"
if [ -f "$HOME/.bash_profile" ]; then
    PROFILE_FILE="$HOME/.bash_profile"
elif [ -f "$HOME/.bash_login" ]; then
    PROFILE_FILE="$HOME/.bash_login"
fi

touch "$PROFILE_FILE"
if ! grep -q "$MARKER" "$PROFILE_FILE"; then
    cat >> "$PROFILE_FILE" <<'EOF'

# ---- Custom environment (appended by setup_environment.sh) ----
if [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi
EOF
fi

# 3,4c Reload ~/.bashrc in the current shell context and print verification steps.
source "$HOME/.bashrc"
echo "Applied for $HOME (login hook in $PROFILE_FILE)."
echo "If you ran ./setup_environment.sh directly, now run:  source \"$HOME/.bashrc\""
