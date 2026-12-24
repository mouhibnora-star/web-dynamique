#!/bin/bash
set -e

TOMCAT_VERSION="9.0.125"
TOMCAT_HOME="$HOME/tomcat9-${TOMCAT_VERSION}"
ARCHIVE="apache-tomcat-${TOMCAT_VERSION}.tar.gz"
URL="https://dlcdn.apache.org/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/${ARCHIVE}"

if [ -x "$TOMCAT_HOME/bin/catalina.sh" ]; then
    echo "Tomcat est déjà installé."
    exit 0
fi

TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

echo "Téléchargement de Tomcat ${TOMCAT_VERSION}..."
curl -fL "$URL" -o "$TEMP_DIR/$ARCHIVE"

mkdir -p "$TOMCAT_HOME"
tar -xzf "$TEMP_DIR/$ARCHIVE" -C "$TOMCAT_HOME" --strip-components=1

chmod +x "$TOMCAT_HOME/bin/"*.sh

echo "Installation terminée."
"$TOMCAT_HOME/bin/version.sh"
