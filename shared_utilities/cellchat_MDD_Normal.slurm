#!/bin/bash
#SBATCH -J 13.cellchat.MDD.Normal_%a
#SBATCH -o 13.cellchat.MDD.Normal_%a.out.txt
#SBATCH -e 13.cellchat.MDD.Normal_%a.err.txt
#SBATCH --mem=300G
#SBATCH -n 8
#SBATCH --mail-type=ALL
#SBATCH --mail-user=zm77@duke.edu

module load Anaconda3
source ~/.bashrc
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc


Rscript --vanilla 13.cellchat.MDD.Normal.R
