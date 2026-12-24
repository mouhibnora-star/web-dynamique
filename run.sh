#!/bin/bash
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
TOMCAT_HOME="$HOME/tomcat9-9.0.125"

# Installer Tomcat si nécessaire
if [ ! -x "$TOMCAT_HOME/bin/catalina.sh" ]; then
    bash "$PROJECT_DIR/.devcontainer/setup-tomcat.sh"
fi

# Compiler le projet
cd "$PROJECT_DIR"
echo "Compilation du projet JSP..."
mvn clean package

# Vérifier le fichier WAR
WAR="$PROJECT_DIR/target/cours-jsp-master.war"

if [ ! -f "$WAR" ]; then
    echo "Erreur : fichier WAR introuvable."
    exit 1
fi

# Arrêter une ancienne instance si nécessaire
"$TOMCAT_HOME/bin/shutdown.sh" || true
sleep 2

# Déployer l'application
rm -rf "$TOMCAT_HOME/webapps/cours-jsp-master"
rm -f "$TOMCAT_HOME/webapps/cours-jsp-master.war"

cp "$WAR" "$TOMCAT_HOME/webapps/"

# Démarrer Tomcat
echo "Démarrage de Tomcat..."
"$TOMCAT_HOME/bin/startup.sh"

echo "Application déployée !"
echo "Contexte : /cours-jsp-master/"
echo "Port : 8080"
