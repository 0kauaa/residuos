#!/bin/bash

while find ./videos -type f -name '*.zip' -print -quit | grep -q .; do
    find ./videos -type f -name '*.zip' -execdir unzip -o {} \;
done
