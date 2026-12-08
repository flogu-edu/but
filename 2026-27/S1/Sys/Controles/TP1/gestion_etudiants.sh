#!/bin/bash

echo "Nombre d'arguments reçus : $#"

if [ $# -lt 3 ]; then
    echo "Erreur : vous devez fournir au minimum 3 arguments."
    exit 1
fi

echo "Classe : $1"
echo "Enseignant : $2"

case $1 in
    BTS1)
        echo "Première année de BTS"
        ;;
    BTS2)
        echo "Deuxième année de BTS"
        ;;
    *)
        echo "Classe inconnue"
        ;;
esac

echo "Liste des étudiants :"
numero=1

for (( i=3; i <= $#; i++ )) do
    echo "$numero : ${!i}"
    numero=$(( numero + 1 ))
done

nbEtudiants=$(( numero - 1 ))
echo "Nombre d'étudiants inscrits : $nbEtudiants"