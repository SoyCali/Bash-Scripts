#!/bin/bash

if [ -z "$1" ]; then
    echo "Error: no username provided." >&2
    echo "Usage: sudo $0 <username>" >&2
    exit 1
fi

USERNAME="$1"
GROUP="dev_group"
TEMP_PASS="Admin123!"

if [ "$EUID" -ne 0 ]; then
    echo "Error: run this script with sudo/root." >&2
    exit 1
fi

if id "$USERNAME" &>/dev/null; then
    echo "Error: user '$USERNAME' already exists." >&2
    exit 1
fi

# Create the group only if it does not exist
if ! getent group "$GROUP" > /dev/null; then
    groupadd "$GROUP" && echo "Group '$GROUP' created."
else
    echo "Group '$GROUP' already exists."
fi

# Add the user 
useradd -m -s /bin/bash -g "$GROUP" "$USERNAME" || exit 1
echo "$USERNAME:$TEMP_PASS" | chpasswd
# Expire the password so a change is forced at first login
chage -d 0 "$USERNAME"
echo "User '$USERNAME' created. Temporary password: $TEMP_PASS"

echo "/etc/passwd"
cat /etc/passwd
