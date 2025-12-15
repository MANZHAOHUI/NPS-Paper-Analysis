# Slides 2-4: DEGs by Cell Subtype Bar Charts

## Description
Bar charts showing the number of differentially expressed genes (DEGs) by cell subtype for three cohorts:
- **Slide 2:** AD cohort (+/- MDD)
- **Slide 3:** Older cognitively normal (+/- MDD)
- **Slide 4:** Young cohort (+/- MDD)

## Scripts in this folder

### For AD Cohort (Slide 2)
- `12_AD_DEP_cell_type_DE_analysis_adjusted.R` - Runs NEBULA differential expression analysis
- `14_AD_DEP_cell_type_subset_FDR.R` - Applies two-step FDR correction

### For Older Normal Cohort (Slide 3)
- `14_Normal_DEP_cell_type_subset_FDR.R` - Two-step FDR correction for Normal DEP results

### For Young MDD Cohort (Slide 4)
- `MDD_cell_type_DE_analysis.R` - NEBULA DE for young cohort
- `MDD_cell_type_subset_FDR.R` - Two-step FDR correction

## Data Files (DCC paths)

### AD Cohort
- Input: `/objects/9.integrated_with_mayo_annotations.rds`
- Output: `/objects/nebula_results_AD_DEPR/*_filtered_two_step_FDR.csv`

### Older Normal Cohort
- Output: `/objects/nebula_results_Normal_DEPR/*_filtered_two_step_FDR.csv`

### Young MDD Cohort
- Input: `/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/10.integrated_with_mayo_annotations.rds`
- Output: `/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/nebula_results/*_filtered_two_step_FDR.csv`

## Key Parameters
- **FDR threshold:** < 0.1
- **Log2FC threshold:** |log2FC| > 0.2
- **Cell types:** Mayo cell type annotations
- **DoubletFinder score filter:** < 0.75

## Two-Step FDR Method
1. Filter genes by |log2FC| > 0.2
2. Apply FDR correction (Benjamini-Hochberg) to filtered subset

## Execution
```bash
# For AD cohort
conda activate /hpc/group/adrc/zm77/software/zmnebula
sbatch 12_AD_DEP_cell_type_DE_analysis_adjusted.slurm

# Then apply FDR correction
Rscript 14_AD_DEP_cell_type_subset_FDR.R
```

## Key Findings from Slides
- **AD cohort:** Highest DEGs in GABAergic neurons (~200), followed by glutamatergic (~50) and microglia (~50)
- **Older Normal:** Similar pattern with GABAergic leading
- **Young MDD:** Large numbers of DEGs across neuronal subtypes
