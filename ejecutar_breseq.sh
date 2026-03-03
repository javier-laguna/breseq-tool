#!/bin/bash

# Script para ejecutar breseq con los archivos disponibles
# Directorio con los datos
DATA_DIR="/Users/javierl/Documents/ensambles/ensav1/src"
OUTPUT_DIR="$(pwd)/output_gbff"

# Crear directorio de salida
mkdir -p "$OUTPUT_DIR"

# Archivo de referencia
# REFERENCE="/data/GCF_000010245.2_ASM1024v1_genomic.fna"
REFERENCE="/data/genomic.gbff"

echo "Ejecutando breseq..."
echo "Referencia: $REFERENCE"
echo "Archivos FASTQ disponibles:"
docker run --rm --entrypoint="" -v "$DATA_DIR:/data" breseq:latest ls -1 /data/*.fastq.gz
echo ""
echo "Salida se guardará en: $OUTPUT_DIR"
echo ""

# Ejecutar breseq para la muestra 234
echo "Procesando muestra 234..."
docker run --rm \
    -v "$DATA_DIR:/data" \
    -v "$OUTPUT_DIR:/output" \
    breseq:latest \
    -r "$REFERENCE" \
    -o /output/muestra_234 \
    -j 4 \
    /data/234_S41_R1_001.fastq.gz /data/234_S41_R2_001.fastq.gz

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Análisis de muestra 234 completado"
else
    echo ""
    echo "✗ Error en el análisis de muestra 234"
fi

echo ""
echo "Procesando muestra C13..."
docker run --rm \
    -v "$DATA_DIR:/data" \
    -v "$OUTPUT_DIR:/output" \
    breseq:latest \
    -r "$REFERENCE" \
    -o /output/muestra_C13 \
    -j 4 \
    /data/C13_S42_R1_001.fastq.gz /data/C13_S42_R2_001.fastq.gz

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Análisis de muestra C13 completado"
else
    echo ""
    echo "✗ Error en el análisis de muestra C13"
fi

echo ""
echo "Análisis completado. Resultados en: $OUTPUT_DIR"
