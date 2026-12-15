#!/bin/bash

if [ "$#" != 1 ]; then
    echo "Mauvais nombre d'argument"
fi

proc=$(head -n 1 /proc/$1/status | cut -f 2)

echo $proc