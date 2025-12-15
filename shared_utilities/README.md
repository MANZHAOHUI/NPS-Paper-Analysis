# Shared Utilities - SLURM Job Scripts

## Description
SLURM submission scripts for running analyses on the DCC cluster.

## Files in this folder

### Differential Expression
- `12_AD_DEP_cell_type_DE_analysis_adjusted.slurm` - NEBULA DE for AD cohort
- `MDD_cell_type_DE_analysis.slurm` - NEBULA DE for young MDD cohort

### CellChat Analysis
- `16_cellchat_AD_DEP.slurm` - CellChat for AD cohort
- `17_cellchat_Normal_DEP.slurm` - CellChat for Normal cohort
- `cellchat_MDD_Normal.slurm` - CellChat for young MDD cohort

## Typical SLURM Settings

```bash
#SBATCH --mem=200GB          # Memory allocation
#SBATCH --time=24:00:00      # Wall time
#SBATCH -p scavenger         # Partition (or common)
#SBATCH --output=job_%j.out  # Output file
```

## Conda Environments

### For NEBULA Analysis
```bash
conda activate /hpc/group/adrc/zm77/software/zmnebula
```

### For General Analysis (CellChat, intersections, etc.)
```bash
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc
```

## Interactive Session Alternative
```bash
srun --mem=200GB --pty bash -i
conda activate /hpc/group/adrc/zm77/software/zmnebula
R
# Then run script interactively
```

## Job Submission
```bash
cd /hpc/group/adrc/zm77/LUTZ.MDD/ROSMAP.BIG.10032024/new.analysis.03112025/
sbatch scripts/12_AD_DEP_cell_type_DE_analysis_adjusted.slurm
```

## Monitoring Jobs
```bash
squeue -u $USER           # Check job status
sacct -j <job_id>         # Job accounting info
scancel <job_id>          # Cancel job
```
