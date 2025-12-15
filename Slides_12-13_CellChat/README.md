# Slides 12-13: Cell-Cell Communication Networks (CellChat)

## Description
Chord diagrams showing differential cell-cell communication between MDD and non-MDD groups:
- **Slide 12:** Number of interactions
- **Slide 13:** Strength of interactions

Two cohorts compared:
- AD samples (left diagrams)
- Cognitively normal samples (right diagrams)

## Scripts in this folder

### Main CellChat Analysis
- `16_cellchat_AD_DEP.R` - CellChat analysis for AD cohort (+/- MDD)
- `17_cellchat_Normal_DEP.R` - CellChat analysis for Normal cohort (+/- MDD)
- `cellchat_MDD_Normal.R` - CellChat for young MDD cohort

### Visualization Fixes
- `18_cellchat_AD_DEP_fix_heatmaps.R` - Regenerates heatmaps with improved formatting
- `18_cellchat_Normal_DEP_fix_heatmaps.R` - Regenerates Normal cohort visualizations

## Data Files (DCC paths)

### Input
- `/objects/9.integrated_with_mayo_annotations.rds` - Main Seurat object
- Clinical data: `/ROSMAP_depr_clinical.csv`

### Output
- `/objects/cellchat_AD_DEPR/`
  - `LOAD_DEPR_vs_Normal.cellchat.rds` - Merged CellChat object
  - Chord diagram PNGs (number and strength)
  - Heatmap PNGs
- `/objects/cellchat_Normal_DEPR/`
  - Similar outputs for Normal cohort

## Key Parameters

### CellChat Settings
- Default assay: SCT (normalized data)
- Cell type labels: Mayo cell type annotations
- Comparison: MDD vs no MDD within each cohort

### Visualization
- Blue arcs: Increased interactions in MDD group
- Red arcs: Decreased interactions in MDD group
- Arc thickness: Magnitude of change

## Key Findings

### Slide 12 - Number of Interactions
- **Overall:** Net decrease in cell-cell communication (CCC) in MDD group
- **AD samples:** 
  - Fewer/weaker interactions between GABAergic, Glutamatergic, and Interneurons (red arcs)
  - Increased interactions between GABAergic neurons and microglia (blue)
  - Increased interactions between Glutamatergic neurons and Bergman glial cells (blue)
- **Normal samples:**
  - Overall net decrease in CCC for most cell type pairs

### Slide 13 - Strength of Interactions
- **AD samples:** Increased strength between GABAergic and Glutamatergic neurons
- This pattern differs from cognitively normal samples

## Execution

```bash
# Run CellChat analysis
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc

# AD cohort
sbatch 16_cellchat_AD_DEP.slurm
# or interactively:
srun --mem=200GB --pty bash -i
Rscript 16_cellchat_AD_DEP.R

# Normal cohort
sbatch 17_cellchat_Normal_DEP.slurm

# Fix heatmaps if needed
Rscript 18_cellchat_AD_DEP_fix_heatmaps.R
Rscript 18_cellchat_Normal_DEP_fix_heatmaps.R
```

## CellChat Workflow Summary

1. Create CellChat objects for each condition (MDD, no MDD)
2. Identify over-expressed ligands and receptors
3. Compute communication probability
4. Infer cellular communication network
5. Merge objects for comparison
6. Compare number and strength of interactions
7. Generate visualizations (chord diagrams, heatmaps)

## Notes
- Memory requirement: ~200GB for full analysis
- Analysis uses Mayo cell type annotations for biological interpretability
- Chord diagrams show relative changes, not absolute values
