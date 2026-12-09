#!/bin/bash

set -euo pipefail

CONTAINER=/nfs7/BPP/Weisberg_Lab/lab_members/zaccaron/programs/braker3/braker3_container

PROJECT_ROOT=$(realpath ..)     # scripts/ -> project/
WORKDIR=$(pwd)                   # project/scripts

mkdir -p "${WORKDIR}/singularity_tmp" "${WORKDIR}/augustus_config"
export SINGULARITY_TMPDIR="${WORKDIR}/singularity_tmp"
export TMPDIR="${WORKDIR}/singularity_tmp"

# Copy Augustus config out (needs to be writable for training) [web:7]
singularity exec -B "${PROJECT_ROOT}:${PROJECT_ROOT}" "$CONTAINER" \
  cp -r /opt/Augustus/config "${WORKDIR}/augustus_config"

singularity exec \
  -B "${PROJECT_ROOT}:${PROJECT_ROOT}" \
  -B "${SINGULARITY_TMPDIR}:${SINGULARITY_TMPDIR}" \
  -B "${WORKDIR}/augustus_config:/opt/Augustus/config" \
  "$CONTAINER" braker.pl \
    --AUGUSTUS_CONFIG_PATH=/opt/Augustus/config \
    --genome="${PROJECT_ROOT}/data/genome/OR-Ennis-d.fasta" \
    --prot_seq="${PROJECT_ROOT}/data/proteins/proteins.fasta" \
    --bam="${PROJECT_ROOT}/data/RNAseq/output/OR-Ennis-d/Aligned.sortedByCoord.out.bam" \
    --workingdir="${WORKDIR}/OR-Ennis-d" \
    --threads 12 \
    --busco_lineage eukaryota_odb10
