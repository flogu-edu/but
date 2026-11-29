#!/bin/bash
echo "Menu"
echo "1: Affichage repertoire courant"
echo "2: Liste des fichiers du repertoire"
echo "3: Informations sur un fichier"
echo "4: Changement de repertoire"
echo "5: N premieres lignes d'un fichier"
echo "0: Sortie"
echo "Choix: "
read choix

case $choix in
    0)
        echo "Adieu"
        exit 0
    ;;
    1)
        pwd
    ;;
    2)
        ls
    ;;
    3)
        echo "Entrez le chemin du fichier"
        read chemin
        ls -la $chemin
    ;;
    4)
        echo "Entrez le nouveau repertoire"
        read repertoire
        cd $repertoire
    ;;
    5)
        echo "Entrez le chemin du fichier"
        read fichier
        echo "Entrez le nombre de lignes"
        read lignes
        head -n $lignes $fichier
    ;;
    *)
        echo "Choix invalide"
    ;;

esac