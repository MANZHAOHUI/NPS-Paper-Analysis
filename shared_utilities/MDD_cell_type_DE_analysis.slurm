#!/bin/bash
#SBATCH -J 11.cell_type_DE_analysis_%a
#SBATCH -o 11.cell_type_DE_analysis_%a.out.txt
#SBATCH -e 11.cell_type_DE_analysis_%a.err.txt
#SBATCH --mem=300G
#SBATCH -n 8
#SBATCH --mail-type=ALL
#SBATCH --mail-user=zm77@duke.edu
#SBATCH --array=1-11


module load Anaconda3
source ~/.bashrc
conda activate /hpc/group/adrc/zm77/software/zmnebula


Rscript --vanilla 11.cell_type_DE_analysis.R
