#!/bin/bash

#repertoire parent
PROJECT_HOME=/opt/scripts-shell/tp-repertoire

#Recuperation des parametres
folder1="$1"
folder2="$2"
folder3="$3"

#Création des répertoire

mkdir -p  "$PROJECT_HOME/$folder1"

mkdir -p  "$PROJECT_HOME/$folder2"

mkdir -p  "$PROJECT_HOME/$folder3"

#Vérification en listant les repertoires crées

ls -ald "$PROJECT_HOME"
