#! /bin/bash


for RESULTS in output/*/overview.tsv; do

	OUTNAME=$(echo $RESULTS | sed 's/\.tsv$/_results.txt/g')

	awk -v FS="\t" '{if($6>1) print $1"\t"$7"\t"$8}' $RESULTS > $OUTNAME
done