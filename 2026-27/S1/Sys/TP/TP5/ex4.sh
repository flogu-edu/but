
#!/bin/bash

echo "#################################################"
echo "##### Et c'est parti pour le script Shell #######"
echo "#################################################"

# Variables concernant l'utilisateur
echo "Votre nom d'utilisateur est : $USER"
echo "Votre nom d'ordinateur est : $HOSTNAME"

# Variables concernant les répertoires
echo "Vous êtes dans le répertoire : $PWD"
echo "Votre répertoire personnel est : $HOME"

# Variable concernant le chemin
echo "Les commandes sont exécutées dans le chemin : $PATH"

# Variable concernant le shell
echo "Votre type de shell est : $SHELL"

# Une variable créée avec export dans un terminal est transmise à ses processus enfants, mais elle n'est pas automatiquement conservée dans un nouveau terminal.
# Une variable créée avec export dans ~/.bashrc est accessible de manière permanente dans tous les terminaux
