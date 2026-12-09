#! /bin/bash


# simple script to count number of genes with specific GO terms assigned to


# single-colunm file with GO terms
GOTERMS=$1


# find classification files
find output/ -name GO.out.filt.txt | while read GOOUT; do

   # isolate name
   ISOLATE=$(echo $GOOUT | awk -v FS="/" '{print $2}')


   # for each family
   cat $GOTERMS | while read GO; do

      # count number of domains found
      COUNT=$(grep -c $GO $GOOUT)
      echo $ISOLATE$'\t'$GO$'\t'$COUNT
   done


done
