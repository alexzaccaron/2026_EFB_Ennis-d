#! /bin/bash


# output format6 containing qlen and slen at the end:
# -outfmt \"6 qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore qlen slen\"
BLAST_OUT=$1

cat $BLAST_OUT | \
   awk '{if(($8-$7+1)/$13 >= 0.5 && ($10-$9+1)/$14 >= 0.5) print $0}' | \
   awk '{if($3 > 35 || $11 < 1e-80) print $0}' | cut -f 1-12