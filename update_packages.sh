

LOG_FILE="$HOME/update.log"

#  appends output and errors to update.log
exec > >(tee -a "$LOG_FILE") 2>&1

echo "------------------------------------------"
echo "Update started: $(date '+%Y-%m-%d %H:%M:%S')"
echo "----------------------------------------------"

#update loop begins
if command -v apt-get &>/dev/null; then
    echo "Detected APT"
    sudo apt-get update
    sudo apt-get upgrade -y
    sudo apt-get autoremove -y

elif command -v dnf &>/dev/null; then
    echo "Detected DNF"
    sudo dnf upgrade --refresh -y

elif command -v yum &>/dev/null; then
    echo "Detected YUM"
    sudo yum update -y

elif command -v zypper &>/dev/null; then
    echo "Detected Zyper"
    sudo zypper refresh
    sudo zypper --non-interactive update

elif command -v pacman &>/dev/null; then
    echo "Detected Pacman"
    sudo pacman -Syu --noconfirm

else
    echo "No supported core package manager found."
    exit 1
fi

#Updates snap and flatpack
if command -v snap &>/dev/null; then
    echo "Updating Snap packages"
    sudo snap refresh
fi

if command -v flatpak &>/dev/null; then
    echo "Updating Flatpak"
    flatpak update -y
fi

echo "Update finished: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""
