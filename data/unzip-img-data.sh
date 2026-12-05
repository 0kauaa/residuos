#!/bin/bash

while find ./images -type f -name '*.zip' -print -quit | grep -q .; do
    find ./images -type f -name '*.zip' -execdir unzip -o {} \;
done
