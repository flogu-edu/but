#!/bin/bash

if [[ "$#" -lt 1 ]]; then 
    echo "Sans argument"
else
    for (( i=$#; i >= 1; i-- )); do
        echo "${!i}"
    done
fi