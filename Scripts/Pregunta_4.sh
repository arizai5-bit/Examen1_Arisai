#!/bin/bash
# Del archivo coli.gff cuantos están en strand forward y cuantos en reverse

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli.gff
output=/home/ahernandez/Proyecto/Examen1/Outputs

forward=$(cut -f7 "$archivo" | grep -w "+" | wc -l)
reverse=$(cut -f7 "$archivo" | grep -w "-" | wc -l)

# Guardar resultados
echo "Strand Forward:" "$forward" > "$output/4_forward_reverse.txt"
echo "Strand Reverse:" "$reverse" >> "$output/4_forward_reverse.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_4.sh
