#!/bin/bash

cd ./data
fetch-img-data.sh && fetch-vid-data.sh && unzip-img-data.sh && unzip-vid-data.sh
