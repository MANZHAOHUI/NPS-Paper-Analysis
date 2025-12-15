# Slide 8: Microglia Common Genes - Young vs Older

## Description
Table showing 13 common microglial DEGs between young (+/- MDD) and older cognitively normal (+/- MDD) cohorts.

## Scripts in this folder
- `AD_MDD_new_intersection_mayo.R` - Intersection analysis for microglia

## Data Files (DCC paths)

### Input
- `/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/nebula_results/*_filtered_two_step_FDR.csv` (Young)
- `/objects/nebula_results_Normal_DEPR/*_filtered_two_step_FDR.csv` (Older Normal)

### Output
- Intersection tables with fold changes and p-values for common genes

## Key Genes Identified (13 common)

| Gene | Function |
|------|----------|
| IRAK2 | Interleukin-1 receptor-associated kinase, immune signaling |
| PEAK1 | Scaffold protein, cell adhesion |
| HERPUD1 | ER stress response |
| CTNNA3 | Catenin alpha-3, cell adhesion |
| SNRNP70 | Spliceosome component |
| PRAM1 | Myeloid differentiation, lipid binding |
| ATP1B3 | Na+/K+-ATPase subunit |
| GNB4 | G-protein subunit |
| KANSL1 | Histone acetyltransferase complex |
| CD83 | Immune cell activation marker |
| ZNF331 | Zinc finger transcription factor |
| ELL2 | Transcription elongation factor |
| SNX9 | Endocytosis and vesicle trafficking |

## Biological Significance
Microglia are of particular interest for their role in:
- Neuroinflammation
- Neuropsychiatric disease development
- Neurodegenerative disease progression

The 13 common genes include:
- Transcription factors
- Transporters
- Scaffold/adapter proteins (PRAM1, SNX9)

## Execution
```bash
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc
Rscript AD_MDD_new_intersection_mayo.R
```
