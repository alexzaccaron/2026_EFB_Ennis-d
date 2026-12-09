

Identify proteases


The script `scripts/blast_merops.sh`
will print blastp command to be submitted to the cluster. Something like:


./scripts/blast_merops.sh | hqsub - -r run_blastp_merops -q weisberg_lab -p 4 -f 8G


Then, classify the blastp hits based on the best hit

./scripts/classify_proteases.sh


The main output is:
`output/{sample}/{sample}_merops_classification.txt`

with the classification