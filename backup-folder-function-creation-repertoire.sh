#!/bin/bash

#repertoire parent
PROJECT_HOME=/opt/scripts-shell/tp-repertoire
PATH_BACKUP_FOLDER=/opt/scripts-shell/backup-folder
DATE_ACTUELLE=$(date  +"%Y-%m-%d")

#fonction creation des repertoires 
create_directory(){
  echo "-----------------------------"
  echo "Traitement du repertoire $1"

  if [ -d "$PROJECT_HOME/$1" ]; then
    echo "Le repertoire $PROJECT_HOME/$1 existe déjà"
    FOLDER_BACKUP=${1}_${DATE_ACTUELLE}
    echo "backup cree au niveau du repertoire $PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
    mv "$PROJECT_HOME/$1" "$PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
  fi
  echo "création du répertoire $PROJECT_HOME/$1"
  mkdir -p  "$PROJECT_HOME/$1"

  #Vérification en listant les repertoires crées
  ls -ald "$PROJECT_HOME/$1"
}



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
  create_directory $dir
done
