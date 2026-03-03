#!/bin/bash

# Script para ejecutar breseq en Docker
# Uso: ./run.sh [opciones de breseq]

# Directorio con los archivos FASTQ
DATA_DIR="/Users/javierl/Documents/ensambles/ensav1/src"

# Montar el directorio con los datos y el directorio actual para output
docker run --rm \
    -v "$DATA_DIR:/data" \
    -v "$(pwd)/output:/output" \
    breseq:latest \
    "$@"
