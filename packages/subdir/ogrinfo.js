#!/usr/bin/env node
const gdal = require("gdal-async");
const ds = gdal.open(process.argv[2]);
ds.layers.forEach((layer, i) => console.log(`${i}: ${layer.name}`));
