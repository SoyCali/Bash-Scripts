
if ping -c 4 8.8.8.8 > /dev/null 2>&1; then
    echo "Connection to Google DNS (8.8.8.8) is successful."
else
    echo "Cannot connect to Google DNS (8.8.8.8)."
fi
