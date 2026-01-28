#!/usr/bin/env nextflow

/*
 * Quality Control Pipeline for FASTQ files
 * Author: Daniel
 * Description: Automated QC analysis using FastQC and MultiQC
 */

// Parameters
params.reads = "$baseDir/data/*.fastq.gz"
params.outdir = "$baseDir/results"

// Print pipeline info
log.info """
=================================
FASTQ Quality Control Pipeline
=================================
reads   : ${params.reads}
outdir  : ${params.outdir}
=================================
"""

// Create channel for FASTQ files
Channel
    .fromPath(params.reads)
    .set { read_files_ch }

// Process: Run FastQC
process FASTQC {
    tag "${reads.simpleName}"
    publishDir "${params.outdir}/fastqc", mode: 'copy'
    
    input:
    path reads
    
    output:
    path "*.{html,zip}"
    
    script:
    """
    fastqc ${reads} -o .
    """
}

// Process: Run MultiQC
process MULTIQC {
    publishDir params.outdir, mode: 'copy'
    
    input:
    path '*'
    
    output:
    path "multiqc_report.html"
    
    script:
    """
    multiqc .
    """
}

// Workflow
workflow {
    FASTQC(read_files_ch)
    MULTIQC(FASTQC.out.collect())
}