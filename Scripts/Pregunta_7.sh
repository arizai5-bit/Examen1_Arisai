#!/bin/bash
# Del archivo coli_protein.faa cuantas veces se encuentra el string “MR” solo al inicio del renglón

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/coli_protein.faa
output=/home/ahernandez/Proyecto/Examen1/Outputs

string_MR_inicio=$(grep -c "MR" "$archivo")

# Guardar resultados
echo "El string MR se encuentra:" "$string_MR_inicio" "veces solo al inicio del renglón" > "$output/7_string_MR_inicio.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_7.sh
