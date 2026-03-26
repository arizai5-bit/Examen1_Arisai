#!/bin/bash
# Del archivo mirna_human_ensembl_hg38.txt cual es la distancia promedia entre la posición de inicio y fin

archivo=/home/ahernandez/Proyecto/Examen1/Inputs/mirna_human_ensembl_hg38.txt
output=/home/ahernandez/Proyecto/Examen1/Outputs

dist_prom=$(awk -F '\t' '
NR>1 {
    distancia=$3-$2
    sum[$5]+=distancia
    n[$5]++
}
END{
    printf "Distancia = %.1f\n", sum[1]/n[1]
}
' "$archivo"
)

# Guardar resultados
echo "$dist_prom" > "$output/5_dist_prom.txt"

#~/Proyecto/Examen1$ bash Scripts/Pregunta_5.sh
