


if [ -z "$1" ]; then
    echo "Error: no username provided."
    echo "Usage: sudo $0 <username>" 
    exit 1
fi

USERNAME="$1"

if [ "$EUID" -ne 0 ]; then
    echo "Error: run this script with sudo/root."
    exit 1
fi

if ! id "$USERNAME" &>/dev/null; then
    echo "Error: user '$USERNAME' does not exist"
    exit 1
fi

read -r -p "Delete user '$USERNAME' and their home directory? (y/n): " ANSWER
case "$ANSWER" in
    y|Y|yes|YES) ;;
    *) echo "Deletion cancelled."; exit 0 ;;
esac

HOME_DIR=$(getent passwd "$USERNAME" | cut -d: -f6)
if [ -z "$HOME_DIR" ]; then
    echo "Error: home directory not found for '$USERNAME'."
    exit 1
fi

# -r removes the home directory
pkill -u "$USERNAME" 2>/dev/null
userdel -r "$USERNAME" && echo "User '$USERNAME' and home directory '$HOME_DIR' deleted."

echo "########## /etc/passwd #########"
cat /etc/passwd
