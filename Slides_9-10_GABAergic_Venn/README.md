# Slides 9-10: GABAergic Common Genes (Venn Diagrams)

## Description
Venn diagrams for GABAergic neuron DEGs:
- **Slide 9:** Young (+/- MDD) vs AD (+/- MDD) - 14 common genes
- **Slide 10:** Older CN (+/- MDD) vs AD (+/- MDD) - 6 common genes

## Scripts in this folder
- `15_AD_DEP_vs_MDD_new_intersection_mayo.R` - For Young vs AD comparison (Slide 9)
- `15_AD_DEP_vs_Normal_DEP_intersection_mayo.R` - For Older CN vs AD comparison (Slide 10)

## Data Files (DCC paths)

### Input
- `/objects/nebula_results_AD_DEPR/*GABAergic*_filtered_two_step_FDR.csv`
- `/objects/nebula_results_Normal_DEPR/*GABAergic*_filtered_two_step_FDR.csv`
- `/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/nebula_results/*GABAergic*_filtered_two_step_FDR.csv`

### Output
- Venn diagram PNG files
- Intersection CSV tables

## Key Genes - Slide 10 (Older CN vs AD)

| Gene | log2FC (Older) | log2FC (AD) | Function |
|------|----------------|-------------|----------|
| **GABRA6** | -0.37 | 0.25 | GABA-A receptor alpha 6 subunit |
| ZBTB8A | -0.32 | 0.23 | Zinc finger transcription factor |
| ADHFE1 | -0.33 | 0.24 | Alcohol dehydrogenase |
| PRPF4 | 0.26 | 0.27 | Pre-mRNA splicing factor |
| YIPF7 | -0.30 | 0.23 | Golgi membrane protein |
| MTERF3 | -0.24 | -0.23 | Mitochondrial transcription termination factor |

## Key Genes - Slide 9 (Young vs AD)
14 common genes identified including:
- INTS9, AGPAT1, KCNC4, HSDL1, UPP2, CCAR2
- GABPB1-AS1, ANKMY1, INSYN1, PLCE1, MYRFL, LRRC29
- HS3ST2, RPP21

## Notable Finding
**GABRA6** (GABA-A receptor alpha 6 subunit) identified in Older CN vs AD comparison:
- Opposite fold change directions between cohorts
- Critical for GABAergic neurotransmission
- Implicated in both neuropsychiatric and neurodegenerative conditions

## Execution
```bash
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc
Rscript 15_AD_DEP_vs_MDD_new_intersection_mayo.R
Rscript 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R
```
