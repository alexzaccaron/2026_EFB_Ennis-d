#! /bin/bash



DB=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/db/dbcan_db


eval "$(/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/miniforge3/condabin/conda shell.bash hook)"
conda activate dbcan_env



for FASTA in ../input/*fasta; do
   
   NAME=$(basename $FASTA | sed 's/\.fasta//g')

   mkdir -p output/$NAME/

   run_dbcan CAZyme_annotation \
      --threads 12 \
      --input_raw_data $FASTA \
      --output_dir output/$NAME/ \
      --db_dir $DB \
      --mode protein

done


