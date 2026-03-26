#!/bin/bash
#Del archivo coli.gff cuantos genes están repetidos por posición

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli.gff
output=/home/ahernandez/Proyecto/Examen1/Outputs

gen_repet=$(cut -f3,4,5 "$archivo" | grep -w "gene" | sort | uniq | wc -l)

# Guardar resultados
echo "Genes repetidos por posición:" "$gen_repet" > "$output/3_gen_repetido.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_3.sh
