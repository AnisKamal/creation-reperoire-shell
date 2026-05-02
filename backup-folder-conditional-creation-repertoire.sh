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

#Recuperation des parametres
folder1="$1"
folder2="$2"
folder3="$3"

#Création des répertoire

#traitement du folder 1
if [ -d "$PROJECT_HOME/$folder1" ]; then
  echo "Le répertoire $PROJECT_HOME/$folder1 existe déjà"
  FOLDER_BACKUP=${folder1}_${DATE_ACTUELLE}
  echo "backup cree au niveau du repertoire $PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
  mv "$PROJECT_HOME/$folder1" "$PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
fi
echo "création du répertoire $PROJECT_HOME/$folder1"
mkdir -p  "$PROJECT_HOME/$folder1"

#traitement du folder 2
if [ -d "$PROJECT_HOME/$folder2" ]; then
  echo "Le répertoire $PROJECT_HOME/$folder2 existe déjà"
  FOLDER_BACKUP=${folder2}_${DATE_ACTUELLE}
  echo "backup cree au niveau du repertoire $PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
  mv "$PROJECT_HOME/$folder2" "$PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
fi
echo "création du répertoire $PROJECT_HOME/$folder2"
mkdir -p  "$PROJECT_HOME/$folder2"

#traitement du folder 3
if [ -d "$PROJECT_HOME/$folder3" ]; then
  echo "Le répertoire $PROJECT_HOME/$folder3 existe déjà"
  FOLDER_BACKUP=${folder3}_${DATE_ACTUELLE}
  echo "backup cree au niveau du repertoire $PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
  mv "$PROJECT_HOME/$folder3" "$PATH_BACKUP_FOLDER/$FOLDER_BACKUP"
fi
echo "création du répertoire $PROJECT_HOME/$folder3"
mkdir -p  "$PROJECT_HOME/$folder3"


#Vérification en listant les repertoires crées

ls -ald "$PROJECT_HOME"
