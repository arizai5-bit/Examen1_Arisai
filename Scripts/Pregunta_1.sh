#!/bin/bash
# Del archivo coli.gff, obtener el gene con menor y mayor posición de inicio

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli.gff
output=/home/ahernandez/Proyecto/Examen1/Outputs

# Gene con menor posición de inicio
gen_menor=$(grep -w "gene" "$archivo" | sort -k4,4n | head -n 1)

# Gene con mayor posición de inicio
gen_mayor=$(grep -w "gene" "$archivo" | sort -k4,4n | tail -n 1)

# Guardar resultados
echo "Gene menor:" "$gen_menor" > "$output/1_genes_extrem.txt"
echo "Gene mayor:" "$gen_mayor" >> "$output/1_genes_extrem.txt"


#~/Proyecto/Examen1$ bash Scripts/Pregunta_1.sh
