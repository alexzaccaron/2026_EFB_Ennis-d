
#! /bin/bash

ISOLATE=OR-Ennis-d

rm -rf output/annie/$ISOLATE
rm -rf output/gag/$ISOLATE
rm -rf output/table2asn/$ISOLATE

ANNIE=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/programs/genomeannotation-annie-4bb3980/annie.py
GAG=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/programs/gag/genomeannotation-GAG-997e384/gag.py
TAB2ASN=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/programs/table2asn


FASTA=../../analysis2/input/OR-Ennis-d.fasta
GFF=input/OR-Ennis-d.gff    # gene annotation from BRAKER
IPR=../05interpro/output/OR-Ennis-d/OR-Ennis-d_ips_out_filt.txt   # interproscan output table
UNIPROT_BLAST_OUT=../09uniprot/output/OR-Ennis-d/OR-Ennis-d_uniprot_blast_filt.txt    # blastp output against uniprot db
UNIPROT_DB=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/db/swissprot/uniprot_sprot_20241103.fasta   # uniprot fasta file
PANNZER=../10pannzer/OR-Ennis-d/GO.out.txt




mkdir -p output/annie/${ISOLATE}
python $ANNIE \
   --iprscan $IPR \
   --blast-output $UNIPROT_BLAST_OUT \
   --gff $GFF \
   -db $UNIPROT_DB \
   --fix_bad_products \
   --output output/annie/${ISOLATE}/out_annie_prelim.txt


mv fix_bad_products.log output/annie/${ISOLATE}/


# split the output above so that interpro scan results are in a separate file. I do it because I want to replace the GO terms with the GO terms found with pannzer, instead of the GO terms associated with interpro domains
awk '$2=="Dbxref"' output/annie/${ISOLATE}/out_annie_prelim.txt > output/annie/${ISOLATE}/out_annie_dbxref.txt
awk '$2!="Dbxref"' output/annie/${ISOLATE}/out_annie_prelim.txt > output/annie/${ISOLATE}/out_annie_prod.txt



# get 3-column table with GO terms from PANNZER
cat \
   <(cat $PANNZER | sed 's/, /|/g' | awk '{print $1"\tDbxref\t"$2}') \
   <(grep -v "GO:" output/annie/${ISOLATE}/out_annie_dbxref.txt) | sort -k1,1 -k3,3 > output/annie/${ISOLATE}/out_annie_dbxref_pannzerGO.txt


# concatenate the products with dbxref into a new annotation table that will be used in GAG
cat output/annie/${ISOLATE}/out_annie_dbxref_pannzerGO.txt output/annie/${ISOLATE}/out_annie_prod.txt > output/annie/${ISOLATE}/out_annie_new.txt


# One more thing, remove gene names. We don't need it, and it's often meaningless.
awk '$2!="name"' output/annie/${ISOLATE}/out_annie_new.txt > a
mv -f a output/annie/${ISOLATE}/out_annie_new.txt 


# But fist, fix some product name issues
## fix some bad product names. I have a 2-column table with product descriptions to be replaced
cat input/fix_prod_names.txt | tr '\t' '\n' | while read OLD; do read NEW; sed -i "s|$OLD.*|$NEW|g" output/annie/${ISOLATE}/out_annie_new.txt; done

# replace commas with tilda. Why? because table2asn always split product description at commas, and what is after comma becomes a note in the genbank file
sed -i '/\tproduct\t/ s/,/~/g' output/annie/${ISOLATE}/out_annie_new.txt


# remove these functional descriptions for genes
grep -vi "Uncharacterized protein" output/annie/${ISOLATE}/out_annie_new.txt > a
mv -f a output/annie/${ISOLATE}/out_annie_new.txt
sed -i 's/ C1672.09//g' output/annie/${ISOLATE}/out_annie_new.txt
sed -i 's/ C513.07//g' output/annie/${ISOLATE}/out_annie_new.txt


### generate feature table with GAG
mkdir -p output/gag/
python2 $GAG \
   --fasta $FASTA \
   --gff $GFF \
   --anno output/annie/${ISOLATE}/out_annie_new.txt \
   --out output/gag/${ISOLATE}


## add locus tag to GFF files
awk '{if($3=="gene") print $0";locus_tag="substr($9,4,13); else print $0}' output/gag/${ISOLATE}/genome.gff > a
mv -f a output/gag/${ISOLATE}/genome.gff


# replace '|' by comma to separate GO terms 
sed -i 's/|GO:/,GO:/g' output/gag/${ISOLATE}/genome.gff



### generate sqn file with table2asn

# first, get the required files

mkdir -p output/table2asn/${ISOLATE}/
cp $FASTA output/table2asn/${ISOLATE}/genome.fsa
cp output/gag/${ISOLATE}/genome.gff output/table2asn/${ISOLATE}/genome.gff
cp input/template.sbt output/table2asn/${ISOLATE}/template.sbt



# https://www.ncbi.nlm.nih.gov/genbank/genomes_gff/#run
$TAB2ASN -M n -J -c w -euk -t output/table2asn/${ISOLATE}/template.sbt -gaps-min 10 -l align-genus -j "[organism=Anisogramma anomala] [isolate=${ISOLATE}]" -i output/table2asn/${ISOLATE}/genome.fsa -f output/table2asn/${ISOLATE}/genome.gff -o output/table2asn/${ISOLATE}/${ISOLATE}.sqn -Z -V b

# replace "~" with ","!!
sed -i 's/~/,/g' output/table2asn/${ISOLATE}/${ISOLATE}.sqn
sed -i 's/~/,/g' output/table2asn/${ISOLATE}/${ISOLATE}.gbf
sed -i 's/~/,/g' output/table2asn/${ISOLATE}/genome.gff



