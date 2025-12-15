# Slides 5-6: Glutamatergic Common Genes (Venn Diagrams)

## Description
Venn diagrams and tables showing common and distinct glutamatergic DEGs between cohorts:
- **Slide 5:** Older CN (+/- MDD) vs AD (+/- MDD) - 14 common genes
- **Slide 6:** Young (+/- MDD) vs AD (+/- MDD) - 7 common genes

## Scripts in this folder

### Slide 5: Older CN vs AD
- `15_AD_DEP_vs_Normal_DEP_intersection_mayo.R` - Generates Venn diagrams and intersection tables

### Slide 6: Young vs AD
- `15_AD_DEP_vs_MDD_new_intersection_mayo.R` - Compares AD DEGs with young MDD DEGs

## Data Files (DCC paths)

### Input Files
- `/objects/nebula_results_AD_DEPR/*_filtered_two_step_FDR.csv`
- `/objects/nebula_results_Normal_DEPR/*_filtered_two_step_FDR.csv`
- `/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/nebula_results/*_filtered_two_step_FDR.csv`

### Output Files
- `/objects/summary/AD_DEP_ovl_Normal_DEP/` - Slide 5 outputs
- `/objects/summary/AD_DEP_ovl_MDD/` - Slide 6 outputs
- Venn diagram PNG files
- Intersection CSV tables with fold changes and p-values

## Key Genes Highlighted

### Slide 5 (Older CN vs AD) - 14 common genes
| Gene | Function |
|------|----------|
| CCN1 | Promotes cell proliferation, chemotaxis, angiogenesis |
| ARC | Master regulator of synaptic plasticity |
| DUSP1 | Dephosphorylates MAP kinase, stress response |
| JUNB | Activated by stress, inflammation, neuronal injury |
| PTGS2 | Prostaglandin synthesis |
| FOSB | Immediate early gene, transcription factor |

### Slide 6 (Young vs AD) - 7 common genes
| Gene | Function |
|------|----------|
| JUN | Activated by stress, involved in cell death |
| SERPINE2 | Serine protease inhibitor, promotes neurite extension |
| EGR3 | Early growth response transcription factor |
| DUSP1 | MAP kinase phosphatase |

## Key Observations
- Fold changes often have **opposite signs** between Older CN and AD cohorts
- Fold changes have **same direction** between Young and AD cohorts
- Highlights differential molecular responses to MDD in healthy aging vs AD

## Execution
```bash
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc
Rscript 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R
Rscript 15_AD_DEP_vs_MDD_new_intersection_mayo.R
```
