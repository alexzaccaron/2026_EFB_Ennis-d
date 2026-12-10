# Prepare genome for NCBI submission

This sript runs three main tools:

- [Annie](https://genomeannotation.github.io/annie/)
- [GAG](https://genomeannotation.github.io)
- [table2asn](https://ncbiinsights.ncbi.nlm.nih.gov/2023/07/06/table2asn-command-line-program/)

to generate a (near) ready genome for submission.

The script also take as input the output of interproscan, uniprot blastp, and PANNZER annotation.

Main steps:

1. Fist, call Annie to assign functional annotations to genes.
2. Generate a feature table using GAG
3. Generate a sqn file using table2asn



