#! /bin/bash

READS=/nfs7/BPP/Weisberg_Lab/sequencing/Nanopore/Nanopore_20250222_PromethION_EFB/SUPv5_fastq/OR-Ennis-d_supv5.fastq.gz



# select the best reads. Can be very stringent, since mtDNA has lots of coverage
/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/programs/filtlong --keep_percent 10 $READS | pigz -p 4 -c > best20perc_reads.fastq.gz


minimap2 \
   -ax lr:hq \
   OR-Ennis-d_mtDNA.fasta \
   best20perc_reads.fastq.gz | samtools sort -@ 6 -o best20perc_reads_mapped.bam



#------------------

samtools index best20perc_reads_mapped.bam
samtools view best20perc_reads_mapped.bam frag1 | cut -f 1 | sort -u > reads_mapped_mtDNA.txt

filterbyname.sh in=best20perc_reads.fastq.gz names=reads_mapped_mtDNA.txt include=t out=reads_mapped_mtDNA.fastq.gz



#------------------


# sample a portion of the reads
seqtk sample -s 99 reads_mapped_mtDNA.fastq.gz 0.2 | gzip -c >  reads_mapped_mtDNA_sample20perc.fastq.gz


flye \
   --nano-hq reads_mapped_mtDNA_sample20perc.fastq.gz \
   --genome-size 460k \
   --threads 8 \
   --iterations 3 \
   --out-dir flye_out_sample


