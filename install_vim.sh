
if command -v vim >/dev/null 2>&1; then
    echo "Vim is already installed"
    exit 0
fi
echo "Installing vim..."
sudo apt-get update && sudo apt-get install -y vim