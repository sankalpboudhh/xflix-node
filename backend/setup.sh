# Setup file to upload data to MongoDB 
mongo xflix --eval "db.dropDatabase()" 
mongoimport -d xflix -c videos --file data/export-xflix-videos.json


# chmod +x setup.sh
# ./setup.sh