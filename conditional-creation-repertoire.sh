#!/bin/bash

#repertoire parent
PROJECT_HOME=/opt/scripts-shell/tp-repertoire

if [ "$#" -eq 0 ]; then
  echo "Vous n'avez transmis aucun paramètre"
  echo "usage: $0 folder1 folder2 folder3"
  exit 1
fi

if [ "$#" -ne 3 ]; then
  echo "vous devez transmettre les trois répertoires à créer"
  echo "Usage : $0 folder1 folder2 folder3"
  exit 1
fi

#Recuperation des parametres
folder1="$1"
folder2="$2"
folder3="$3"

#Création des répertoire

if [ ! -d "$PROJECT_HOME/$folder1" ]; then
  echo "création du répertoire $PROJECT_HOME/$folder1"
  mkdir -p  "$PROJECT_HOME/$folder1"
else
  echo "Le répertoire $PROJECT_HOME/$folder1 existe déjà"
fi



mkdir -p  "$PROJECT_HOME/$folder2"

mkdir -p  "$PROJECT_HOME/$folder3"

#Vérification en listant les repertoires crées

ls -ald "$PROJECT_HOME/$folder"
