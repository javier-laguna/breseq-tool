#!/bin/bash

# Script de ejemplo para ejecutar breseq con los archivos FASTQ montados
# Ajusta las opciones según tus necesidades

# Directorio con los archivos FASTQ
DATA_DIR="/Users/javierl/Documents/ensambles/ensav1/src"

# Directorio de salida (se creará en el directorio actual)
OUTPUT_DIR="$(pwd)/output"

# Crear directorio de salida si no existe
mkdir -p "$OUTPUT_DIR"

# Ejemplo 1: Ejecutar breseq con un archivo de referencia
# Reemplaza 'reference.gbk' con la ruta a tu archivo de referencia
# docker run --rm \
#     -v "$DATA_DIR:/data" \
#     -v "$OUTPUT_DIR:/output" \
#     breseq:latest \
#     -r /data/reference.gbk \
#     -o /output \
#     /data/234_S41_R1_001.fastq.gz /data/234_S41_R2_001.fastq.gz

# Ejemplo 2: Ejecutar con múltiples muestras
# docker run --rm \
#     -v "$DATA_DIR:/data" \
#     -v "$OUTPUT_DIR:/output" \
#     breseq:latest \
#     -r /data/reference.gbk \
#     -o /output/muestra_234 \
#     /data/234_S41_R1_001.fastq.gz /data/234_S41_R2_001.fastq.gz

# Ejemplo 3: Con más procesadores (ajusta según tu sistema)
# docker run --rm \
#     -v "$DATA_DIR:/data" \
#     -v "$OUTPUT_DIR:/output" \
#     breseq:latest \
#     -r /data/reference.gbk \
#     -j 4 \
#     -o /output \
#     /data/234_S41_R1_001.fastq.gz /data/234_S41_R2_001.fastq.gz

echo "Archivos disponibles en /data:"
docker run --rm --entrypoint="" -v "$DATA_DIR:/data" breseq:latest ls -lh /data

echo ""
echo "Para ejecutar breseq, usa:"
echo "  ./run.sh -r /data/reference.gbk -o /output /data/archivo1.fastq.gz /data/archivo2.fastq.gz"
echo ""
echo "O directamente con docker:"
echo "  docker run --rm -v $DATA_DIR:/data -v $OUTPUT_DIR:/output breseq:latest [opciones]"
