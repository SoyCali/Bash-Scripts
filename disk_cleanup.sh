

# Free space in bytes on the root partition. Trims the output into an integer
freeSpace() { df -B1 --output=avail / | tail -n 1 | tr -d ' '; }


# Delete the contents (not the directory itself) of the directory in $1
cleanDir() {
    local dir="$1"
    if [ -z "$dir" ] || [ "$dir" = "/" ]; then
        echo "Refusing to clean '$dir'" >&2; return 1
    fi
    if [ -d "$dir" ]; then
        echo "Cleaning $dir ..."
        find "$dir" -mindepth 1 -delete 2>/dev/null
    else
        echo "Skipping $dir (not a directory)"
    fi
}



#innitial free space
before=$(freeSpace)
echo "Free space before: $before bytes"


#Cleans each directory
DIRS_TO_CLEAN="/var/log $HOME/.cache"
for d in $DIRS_TO_CLEAN; do
    cleanDir "$d"
done

#Free space after cleanup
after=$(freeSpace)
echo "Free space after:  $after bytes"

#Find freed diskspace
freed=$((after - before))
if [ "$freed" -gt 0 ]; then
    echo "Disk space freed: $freed bytes"
else
    echo "No significant disk space was freed"
fi
