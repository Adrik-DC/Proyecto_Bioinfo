#!/bin/bash
# Scrpit con el proposito de concatenar de forma automatica todos los FASTA en un solo arc>
# Parametros:
## rutaID: la ruta del archivo que va a leer con los IDs de las muestras
## rutaI: la ruta donde se ecnuentran los FASTA
## nombreO: nombre del archivo con los fasta totales

rutaID=$1
rutaI=$2
nombreO=$3

# Limpiar o crear el archivo de salida por si ya existía
> $nombreO

# Bucle for para unir todas las secuencias
for id in $(cat $rutaID); do
    if [ -f "$rutaI/${id}.fasta" ]; then
        cat "$rutaI/${id}.fasta" >> $nombreO
    else
        echo "Aviso: No se encontró ${id}.fasta"
    fi
done
