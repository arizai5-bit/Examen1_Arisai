#!/bin/bash
# Del archivo mirna_human_ensembl_hg38.txt reportar el gene id, chromosoma, inicio y fin

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/mirna_human_ensembl_hg38.txt
output=/home/ahernandez/Proyecto/Examen1/Outputs

gene_id=$(awk -F '\t' '{print $7, $1, $2, $3}' "$archivo" | head)

# Guardar resultados
echo "El gene id, chromosoma, inicio y fin, es:" "$gene_id" > "$output/8_gene_id.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_8.sh
