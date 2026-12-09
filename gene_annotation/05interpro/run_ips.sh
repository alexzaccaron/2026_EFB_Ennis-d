#! /bin/bash

mkdir -p logs/

for FASTA in ../input/*fasta; do
   NAME=$(basename $FASTA | sed 's/\.fasta//g')

   mkdir -p output/$NAME/

   interproscan.sh \
      --disable-precalc \
      --cpu 12 \
      --applications Pfam,CDD \
      --formats TSV \
      --input  $FASTA \
      --outfile output/$NAME/${NAME}_ips_out.txt 2>&1 > logs/${NAME}.log
done
