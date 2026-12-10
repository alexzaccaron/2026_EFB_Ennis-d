# identify GO terms

Run PANNZER online: http://ekhidna2.biocenter.helsinki.fi/sanspanz/


Scripts:

- `pannzer_download_res.sh`: Download results from PANNZER webserver, given the run ID as command argument
- `count_GO_genes.sh`: Count number of genes with specific GO terms assigned to 
- `pannzer2go.sh`: filter PANNZER output and print in a format that is compatible with topGO for GO enrichment
- `plot_count_GO_genes_heatmap.R`: plot count of GO terms 