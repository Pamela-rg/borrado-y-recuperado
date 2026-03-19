#!/bin/bash

TRASH="$HOME/.trash"

if [ ! -d "$TRASH" ]; then
    echo "La carpeta de borrado no existe"
    exit 1
fi

echo "Carpeta de borrado encontrada"

for archivo in "$@"; do
    if [ -e "$TRASH/$archivo" ]; then
        echo "Recuperando '$archivo'..."
        mv "$TRASH/$archivo" .   # mover a directorio actual
    else
        echo "'$archivo' no encontrado en la papelera"
    fi
done
