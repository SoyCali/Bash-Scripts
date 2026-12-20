
IP=$(nslookup example.com | awk '/^Address: / {print $2}' | head -n 1)
if [ -n "$IP" ]; then
    echo "DNS is working. example.com resolves to $IP"
else
    echo "DNS resolution for example.com failed."
fi
