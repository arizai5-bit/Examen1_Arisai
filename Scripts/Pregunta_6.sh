#!/bin/bash
# Del archivo coli_protein.faa cuantas veces se encuentra el string “MR”

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli_protein.faa
output=/home/ahernandez/Proyecto/Examen1/Outputs

string_MR=$(grep -c "MR" "$archivo")

# Guardar resultados
echo "El string MR se encuentra:" "$string_MR" "veces" > "$output/6_string_MR.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_6.sh
