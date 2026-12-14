#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Erreur : il faut exactement 3 arguments."
    exit 1
fi

if [ ! -d "$3" ]; then
    echo "Erreur : le fichier donné n'est pas un répertoire."
    exit 1
fi

chmod -R "$1$2" "$3"

echo "Les droits ont été modifiés avec succès."


