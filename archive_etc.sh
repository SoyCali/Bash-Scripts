
# archive_etc.sh - compare gzip and bzip2 archives of /etc

# Return the size in bytes of the file given as $1
fileSize() { stat -c %s "$1"; }

GZ="/tmp/etc_backup.tar.gz"
BZ="/tmp/etc_backup.tar.bz2"

#Compression
sudo tar -czf "$GZ" /etc 2>/dev/null
sudo tar -cjf "$BZ" /etc 2>/dev/null

#File size
gz_size=$(fileSize "$GZ")
bz_size=$(fileSize "$BZ")

echo "gzip  archive size: $gz_size bytes"
echo "bzip2 archive size: $bz_size bytes"


#Displaying Difference
if [ "$gz_size" -ge "$bz_size" ]; then
    echo "Difference: bzip2 is smaller by $((gz_size - bz_size)) bytes"
else
    echo "Difference: gzip is smaller by $((bz_size - gz_size)) bytes"
fi
