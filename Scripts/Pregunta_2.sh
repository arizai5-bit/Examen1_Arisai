#!/bin/bash
# Del archivo coli.gff cual es la distancia mas grande entre un gene

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli.gff
output=/home/ahernandez/Proyecto/Examen1/Outputs

dist_mayor=$(cut -f3,5 "$archivo" | grep -w "gene" | tail -1)

# Guardar resultados
echo "Distancia mayor:" "$dist_mayor" > "$output/2_distancia_mayor.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_2.sh
