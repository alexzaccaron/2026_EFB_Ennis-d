# Secreted proteins and candidate effectors


Snakemake pipeline that:

- runs signalp6 and signalp5
- merge results, i.e., selects proteins predicted to be secreted by either signalp6 or signalp5
- get mature secreted proteins by trimming the signal peptide
- runs effectorP on the mature secreted proteins