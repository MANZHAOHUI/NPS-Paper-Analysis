#!/bin/bash
#SBATCH -J 12.AD.DEP.cell_type_DE_analysis_adjusted_%a
#SBATCH -o 12.AD.DEP.cell_type_DE_analysis_adjusted_%a.out.txt
#SBATCH -e 12.AD.DEP.cell_type_DE_analysis_adjusted_%a.err.txt
#SBATCH --mem=300G
#SBATCH -n 8
#SBATCH --mail-type=ALL
#SBATCH --mail-user=zm77@duke.edu
#SBATCH --array=1-8


module load Anaconda3
source ~/.bashrc
conda activate /hpc/group/adrc/zm77/software/zmnebula


Rscript --vanilla 12.AD.DEP.cell_type_DE_analysis_adjusted.R
