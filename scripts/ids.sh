# Limpiar o crear el archivo de salida por si ya existía
> B2_kumar.fasta

# Bucle for para unir todas las secuencias
for id in $(cat ids_B2_kumar.txt); do
    if [ -f "/home/adcornejo/Fede/data/haplonet/kumar_2011/${id}.fasta" ]; then
        cat "/home/adcornejo/Fede/data/haplonet/kumar_2011/${id}.fasta" >> B2_kumar.fasta
    else
        echo "Aviso: No se encontró ${id}.fasta"
    fi
done
