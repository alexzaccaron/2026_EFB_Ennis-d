# identify transporters

Snakemake pipeline that performs BLASTp search against the TCDB database, filters BLASTp results such that hist cover query and subject by at least 50%, then classify transporters based on the top BLASTp hit.