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

#Création des répertoire

for dir in "$@"; do
  if [ ! -d "$PROJECT_HOME/$dir" ]; then
    echo "creation du repertoire $PROJECT_HOME/$dir"
    mkdir -p "$PROJECT_HOME/$dir"
  else
    echo "Le réperoire $PROJECT_HOME/$dir existe déjà"
  fi
  #Vérification en listant les repertoires crées

  ls -ald "$PROJECT_HOME/$dir"
done
