#!/bin/sh
set -e

echo "Downloading sample data..."
curl -O https://charts.noaa.gov/ENCs/US1AK90M.zip
unzip US1AK90M.zip

npm install

echo "Expected output with ogrinfo:"
ogrinfo -features ENC_ROOT/US1AK90M/US1AK90M.000

echo "\n\n\n========================\n\n\n"

echo "node-gdal-async output:"
node packages/subdir/ogrinfo.js ENC_ROOT/US1AK90M/US1AK90M.000

echo "\n\n\n========================\n\n\n"

echo "node-gdal-async with S57_CSV output:"
export S57_CSV=node_modules/gdal-async/deps/libgdal/gdal/ogr/ogrsf_frmts/s57/data/
node packages/subdir/ogrinfo.js ENC_ROOT/US1AK90M/US1AK90M.000
