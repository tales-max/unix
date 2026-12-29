#!/usr/bin/env bash
# File: guessinggame.sh

function ask_guess {
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
    read -r guess
}

# Compter les fichiers dans le répertoire courant (sans . et ..)
file_count=$(ls -1A | wc -l)

echo "Bienvenue dans le jeu Guessing Game !"
ask_guess

while [[ $guess -ne $file_count ]]
do
    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ $guess -lt $file_count ]]
    then
        echo "Votre estimation est trop basse. Essayez encore :"
    else
        echo "Votre estimation est trop élevée. Essayez encore :"
    fi
    ask_guess
done

echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $file_count"