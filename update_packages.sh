
# update_packages.sh - update all installed packages and log output to update.log
LOG="update.log"

if command -v apt-get >/dev/null 2>&1; then
    { sudo apt-get update && sudo apt-get upgrade -y; } 2>&1 | tee "$LOG"
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf upgrade -y 2>&1 | tee "$LOG"
elif command -v yum >/dev/null 2>&1; then
    sudo yum update -y 2>&1 | tee "$LOG"
elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Syu --noconfirm 2>&1 | tee "$LOG"
else
    echo "No supported package manager found." | tee "$LOG"; exit 1
fi
echo "Output saved to $LOG"
