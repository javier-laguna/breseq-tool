#!/bin/bash

# Script para construir la imagen Docker de breseq

echo "Construyendo imagen Docker de breseq..."
docker build -t breseq:latest .

if [ $? -eq 0 ]; then
    echo "Imagen construida exitosamente!"
    echo ""
    echo "Para usar breseq, ejecuta:"
    echo "  docker run --rm -v \$(pwd):/data breseq:latest [opciones]"
    echo ""
    echo "O para ver la ayuda:"
    echo "  docker run --rm breseq:latest --help"
else
    echo "Error al construir la imagen"
    exit 1
fi
