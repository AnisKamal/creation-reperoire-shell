#!/bin/bash

#repertoire parent
PROJECT_HOME=/opt/scripts-shell/tp-repertoire

create_directory(){
  if [[ ! -d "$PROJECT_HOME/$1" ]]; then
    echo "creation du repertoire $PROJECT_HOME/$1"
    mkdir -p "$PROJECT_HOME/$1"
  else
    echo "Le réperoire $PROJECT_HOME/$1 existe déjà"
  fi
  #Vérification en listant les repertoires crées

  ls -ald "$PROJECT_HOME/$1"
}

if [[ "$#" -eq 0 ]]; then
  echo "Vous n'avez transmis aucun paramètre"
  echo "usage: $0 folder1 folder2 folder3"
  exit 1
fi

if [[ "$#" -ne 3 ]]; then
  echo "vous devez transmettre les trois répertoires à créer"
  echo "Usage : $0 folder1 folder2 folder3"
  exit 1
fi

#Création des répertoire

for dir in "$@"; do
  create_directory $dir
done
