# Breseq en Docker

Instalación y uso de [breseq](https://github.com/barricklab/breseq) para predicción de mutaciones a partir de datos de re-secuenciación microbiana, usando Docker con Conda y Bioconda.

## Requisitos previos

- **Docker** instalado y en ejecución.
- En macOS/Windows: [Docker Desktop](https://www.docker.com/products/docker-desktop).

### Comprobar Docker

```bash
docker --version
```

## Instalación desde cero

### 1. Clonar o copiar este repositorio

```bash
cd /ruta/donde/quieras/trabajar
# Si usas git:
# git clone <url-del-repo> breseq
# cd breseq
```

### 2. Construir la imagen Docker

Desde el directorio del proyecto:

```bash
./build.sh
```

O manualmente:

```bash
docker build -t breseq:latest .
```

La primera vez puede tardar varios minutos (descarga de Miniconda, dependencias y breseq desde Bioconda).

### 3. Verificar la instalación

```bash
docker run --rm breseq:latest --version
# Debe mostrar algo como: breseq 0.39.0
```

## Configuración

### Directorio de datos (FASTQ y referencia)

Edita `run.sh` y, si usas los scripts de ejemplo, también `ejecutar_breseq.sh`:

- **DATA_DIR**: ruta absoluta a la carpeta donde están tus archivos `.fastq`/`.fastq.gz` y el genoma de referencia (`.fna`, `.gbk`, `.gff`, etc.).

Ejemplo en `run.sh`:

```bash
DATA_DIR="/ruta/a/tu/carpeta/con/fastq/y/referencia"
```

## Uso

### Ayuda de breseq

```bash
./run.sh --help
```

### Ejecutar un análisis

Montando tu carpeta de datos como `/data` y la salida en `./output`:

```bash
./run.sh -r /data/referencia.fna -o /output/mi_muestra -j 4 \
  /data/reads_R1.fastq.gz /data/reads_R2.fastq.gz
```

- `-r`: archivo(s) de referencia (GenBank, GFF3 o FASTA).
- `-o`: carpeta de salida dentro del contenedor (si usas el volumen `./output:/output`, es `./output/nombre_muestra` en tu máquina).
- `-j`: número de CPUs (ajusta según tu máquina).
- Al final: archivos FASTQ (pueden ser `.gz`).

### Con Docker directamente

```bash
docker run --rm \
  -v /ruta/a/tus/datos:/data \
  -v $(pwd)/output:/output \
  breseq:latest \
  -r /data/referencia.fna \
  -o /output/mi_muestra \
  -j 4 \
  /data/R1.fastq.gz /data/R2.fastq.gz
```

### Con docker-compose

```bash
# Edita docker-compose.yml para poner tu DATA_DIR en volumes
docker-compose run breseq -r /data/referencia.fna -o /output/mi_muestra /data/R1.fastq.gz /data/R2.fastq.gz
```

## Estructura del proyecto

```
breseq/
├── Dockerfile          # Imagen: Miniconda + Bioconda + breseq
├── docker-compose.yml
├── .dockerignore
├── .gitignore
├── build.sh            # Construir imagen
├── run.sh              # Ejecutar breseq (ajustar DATA_DIR)
├── ejecutar_breseq.sh  # Ejemplo para varias muestras (ajustar DATA_DIR y REFERENCE)
├── ejemplo_uso.sh      # Ejemplos de comandos
├── output/             # Salida de análisis (ignorada por git)
└── README.md
```

## Resultados

Los resultados se escriben en `output/` (o la ruta que montes como `/output`):

- `index.html`: reporte principal (abrir en el navegador).
- `output.gd`: mutaciones en formato GenomeDiff.
- `output.vcf`: variantes en VCF.
- `summary.html`: resumen de mutaciones.
- `evidence/`: evidencias por mutación.

## Referencias

- [Breseq (GitHub)](https://github.com/barricklab/breseq)
- [Breseq – barricklab](http://barricklab.org/breseq)
- [Bioconda](https://bioconda.github.io/)
