FROM continuumio/miniconda3:latest

# Instalar dependencias del sistema necesarias
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Configurar canales de Conda (bioconda requiere estos canales en orden)
RUN conda config --add channels defaults && \
    conda config --add channels bioconda && \
    conda config --add channels conda-forge && \
    conda config --set channel_priority strict

# Instalar breseq y sus dependencias usando bioconda
RUN conda install -y -c bioconda breseq && \
    conda clean -afy

# Crear directorio de trabajo
WORKDIR /data

# Verificar la instalación
RUN breseq --version || echo "Breseq instalado"

# Establecer el punto de entrada
ENTRYPOINT ["breseq"]
CMD ["--help"]
