#!/bin/bash

TRASH="$HOME/.trash"
[ -d "$TRASH" ] || mkdir -p "$TRASH"  # -d verifica directorio, || -> si no existe, crea

# revisar cada archivo pasado como argumento
for archivo in "$@"; do
    if [ -e "$archivo" ]; then
        echo "Borrando '$archivo'..."
        mv "$archivo" "$TRASH"  # mueve  archivo a la basura
    else
        echo "Archivo '$archivo' no existe"
    fi
done
