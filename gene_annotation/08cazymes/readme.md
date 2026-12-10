
# Identify CAZymes


install dbcan via bioconda. Check: https://run-dbcan.readthedocs.io/en/latest/getting_started/installation.html


Check if worked:
`run_dbcan version`

Need the database. Download: `run_dbcan database --db_dir db --aws_s3`


```
DB=/path/to/db/dbcan_db

run_dbcan CAZyme_annotation \
   --threads 2 \
   --input_raw_data seqs.fasta \
   --output_dir db_out \
   --db_dir $DB \
   --mode protein
```

Scripts:

- `run_dbcan.sh`: run dbcan to find CAZymes
- `extract_results.sh`: summarize results to file `overview.tsv `