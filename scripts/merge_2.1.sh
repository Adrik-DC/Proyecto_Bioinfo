#!/bin/bash
# Script destinado para correr el comando haplogrep3 con sus parametros de reporte extendido y phylotree-rcrs@17.3 y crear un archivo combinado de todos.
# Rutas esperadas:
##	hGrep: Ruta hacia el comando haplogrep en tu dispositivo.
###	 Ejemplo:/home/adcornejo/haplogrep3
##	rutaI: Ruta del input, la carpeta con el/los archivos, por ahora solo reconoce terminaciones `.fa`.
###      Ejemplo:../data/Flores-Huacuja_et_al_2026
##	rutaO: Ruta del output donde se desea escribir el archivo final.
### 	 Ejemplo: ../results
## 	nombreO: Nombre del archivo de output `merge_mtDNA.csv`

hGrep=$1
rutaI=$2
rutaO=$3
nombreO=$4

mkdir $rutaO/single

for archivo in $rutaI/*.fasta; do
	$hGrep/haplogrep3 classify --tree=phylotree-rcrs@17.3 --input=$archivo --output=$rutaO/single/$(basename $archivo .fasta).csv --extend-report
done

chmod 777 $rutaO/single/*

primer_csv=$(ls "$rutaO"/single/*.csv | head -n 1)
head -n 1 "$primer_csv" > "$rutaO"/$nombreO

for archivo in "$rutaO"/single/*.csv; do
	tail -n +2 "$archivo" >> "$rutaO"/$nombreO
done

rm -r $rutaO/single

echo "Arvhivo escrito en $rutaO en $nombreO"
