#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Erreur : il faut exactement 3 arguments."
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "Erreur : $1 n'existe pas."
    exit 1
fi

if [ ! -r "$1" ]; then
    echo "Erreur : $1 n'est pas accessible en lecture."
    exit 1
fi

if [ ! -s "$1" ]; then
    echo "Erreur : $1 est vide."
    exit 1
fi

if [ ! -f "$f2" ]; then
    echo "Erreur : $2 n'existe pas."
    exit 1
fi

if [ ! -r "$f2" ]; then
    echo "Erreur : $2 n'est pas accessible en lecture."
    exit 1
fi

if [ ! -s "$f2" ]; then
    echo "Erreur : $2 est vide."
    exit 1
fi

if [ ! -w "." ]; then
    echo "Pas de droit d'écriture dans le répertoire courant."
    chemin=$(pwd)

    ./ex2.sh u +w "$chemin"

if [ ! -w "." ]; then
    echo "Erreur : impossible d'écrire dans le répertoire."
    exit 1
fi

cat "$1" "$2" > "$3"

echo "Fusion effectuée avec succès."
