#!/bin/bash

#repertoire parent
PROJECT_HOME=/opt/scripts-shell/tp-repertoire
PATH_BACKUP_FOLDER=/opt/scripts-shell/backup-folder
DATE_ACTUELLE=$(date  +"%Y-%m-%d")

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

  echo "-----------------------------"
  echo "Traitement du repertoire $dir"

  if [ -d "$PROJECT_HOME/$dir" ]; then
    echo "Le repertoire $PROJECT_HOME/$dir existe déjà"
    FOLDER_BACKUP=${dir}_${DATE_ACTUELLE}
    echo "backup cree au niveau du repertoire $PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
    mv "$PROJECT_HOME/$dir" "$PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
  fi
  echo "création du répertoire $PROJECT_HOME/$dir"
  mkdir -p  "$PROJECT_HOME/$dir"

  #Vérification en listant les repertoires crées
  ls -ald "$PROJECT_HOME/$dir"
done
