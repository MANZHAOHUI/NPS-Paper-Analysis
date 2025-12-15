#!/bin/bash
#SBATCH -J 17.cellchat.Normal.DEP_%a
#SBATCH -o 17.cellchat.Normal.DEP_%a.out.txt
#SBATCH -e 17.cellchat.Normal.DEP_%a.err.txt
#SBATCH --mem=300G
#SBATCH -n 8
#SBATCH --mail-type=ALL
#SBATCH --mail-user=zm77@duke.edu

module load Anaconda3
source ~/.bashrc
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc


Rscript --vanilla 17.cellchat.Normal.DEP.R
