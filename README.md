# NPS Paper - Figure Documentation

## Project Overview

This repository contains scripts and documentation for reproducing figures in the Neuropsychiatric Symptoms (NPS) paper:

**Cell-type and subtype-specific differential expression in individuals with and without LOAD and co-morbid MDD**

## DCC Directory Structure

**Base Directory (ROSMAP AD/Normal cohorts):**
```
/hpc/group/adrc/zm77/LUTZ.MDD/ROSMAP.BIG.10032024/new.analysis.03112025/
├── objects/
│   ├── 9.integrated_with_mayo_annotations.rds    # Main Seurat object
│   ├── nebula_results_AD_DEPR/                   # DE results: AD +/- MDD
│   ├── nebula_results_Normal_DEPR/               # DE results: Normal +/- MDD
│   ├── cellchat_AD_DEPR/                         # CellChat: AD cohort
│   ├── cellchat_Normal_DEPR/                     # CellChat: Normal cohort
│   └── summary/                                  # Intersection analyses
│       ├── AD_DEP_ovl_Normal_DEP/
│       └── AD_DEP_ovl_MDD/
```

**Young MDD Directory:**
```
/hpc/group/adrc/zm77/LUTZ.MDD/MDD_new/objects/
├── 10.integrated_with_mayo_annotations.rds       # Young cohort Seurat object
└── nebula_results/                               # DE results: Young MDD vs Control
```

## Repository Structure

```
NPS_Paper_Figures/
├── README.md                                     # This file
├── NPS_Paper_Figure_Documentation.docx           # Comprehensive documentation
│
├── Slides_2-4_DEG_BarCharts/                     # DEGs by cell subtype
│   ├── scripts/
│   │   ├── 12_AD_DEP_cell_type_DE_analysis_adjusted.R
│   │   ├── 14_AD_DEP_cell_type_subset_FDR.R
│   │   ├── 14_Normal_DEP_cell_type_subset_FDR.R
│   │   ├── MDD_cell_type_DE_analysis.R
│   │   └── MDD_cell_type_subset_FDR.R
│   └── README.md
│
├── Slides_5-6_Glutamatergic_Venn/                # Glutamatergic DEG intersections
│   ├── scripts/
│   │   ├── 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R
│   │   └── 15_AD_DEP_vs_MDD_new_intersection_mayo.R
│   └── README.md
│
├── Slide_7_Pathway_Glutamatergic/                # Metascape pathway analysis
│   ├── scripts/
│   │   └── 14_AD_DEP_cell_type_subset_FDR.R
│   └── README.md
│
├── Slide_8_Microglia_Common/                     # Microglia Young vs Older
│   ├── scripts/
│   │   └── AD_MDD_new_intersection_mayo.R
│   └── README.md
│
├── Slides_9-10_GABAergic_Venn/                   # GABAergic DEG intersections
│   ├── scripts/
│   │   ├── 15_AD_DEP_vs_MDD_new_intersection_mayo.R
│   │   └── 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R
│   └── README.md
│
├── Slide_11_Pathway_Microglia/                   # Microglia pathway analysis
│   ├── scripts/
│   │   └── 14_AD_DEP_cell_type_subset_FDR.R
│   └── README.md
│
├── Slides_12-13_CellChat/                        # Cell-cell communication
│   ├── scripts/
│   │   ├── 16_cellchat_AD_DEP.R
│   │   ├── 17_cellchat_Normal_DEP.R
│   │   ├── 18_cellchat_AD_DEP_fix_heatmaps.R
│   │   ├── 18_cellchat_Normal_DEP_fix_heatmaps.R
│   │   └── cellchat_MDD_Normal.R
│   └── README.md
│
└── shared_utilities/                             # SLURM job scripts
    ├── 12_AD_DEP_cell_type_DE_analysis_adjusted.slurm
    ├── 16_cellchat_AD_DEP.slurm
    ├── 17_cellchat_Normal_DEP.slurm
    ├── MDD_cell_type_DE_analysis.slurm
    ├── cellchat_MDD_Normal.slurm
    └── README.md
```

## Slide-to-Script Mapping

| Slide | Content | Primary Scripts |
|-------|---------|-----------------|
| 2 | DEGs: AD +/- MDD | 12_AD_DEP_cell_type_DE_analysis_adjusted.R, 14_AD_DEP_cell_type_subset_FDR.R |
| 3 | DEGs: Older CN +/- MDD | DE analysis + 14_Normal_DEP_cell_type_subset_FDR.R |
| 4 | DEGs: Young +/- MDD | MDD_cell_type_DE_analysis.R, MDD_cell_type_subset_FDR.R |
| 5 | Glutamatergic: Older CN vs AD | 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R |
| 6 | Glutamatergic: Young vs AD | 15_AD_DEP_vs_MDD_new_intersection_mayo.R |
| 7 | Pathway: Glutamatergic | DEG scripts + Metascape |
| 8 | Microglia: Young vs Older | Intersection scripts |
| 9 | GABAergic: Young vs AD | 15_AD_DEP_vs_MDD_new_intersection_mayo.R |
| 10 | GABAergic: Older CN vs AD | 15_AD_DEP_vs_Normal_DEP_intersection_mayo.R |
| 11 | Pathway: Microglia | DEG scripts + Metascape |
| 12-13 | CellChat networks | 16_cellchat_AD_DEP.R, 17_cellchat_Normal_DEP.R, 18_*_fix_heatmaps.R |

## Cohort Definitions

| Cohort | Description | N (subjects) |
|--------|-------------|--------------|
| AD +/- MDD | LOAD patients with/without depression | cogdx 4,5 |
| Older CN +/- MDD | Older cognitively normal with/without depression | cogdx 1 |
| Young +/- MDD | Young individuals with/without MDD | MDD_new dataset |

## Key Parameters

- **FDR threshold:** < 0.1
- **Log2FC threshold:** |log2FC| > 0.2
- **Cell type annotations:** Mayo cell types
- **Depression definition:** r_depres 1-3 = DEPR, r_depres 4 = Normal

## Software Dependencies

### R Packages
- Seurat, Matrix, data.table, ggplot2, dplyr
- nebula (differential expression)
- CellChat (cell-cell communication)
- ggvenn (Venn diagrams)
- missForest, NMF, ggalluvial

### Conda Environments
```bash
# For NEBULA analysis
conda activate /hpc/group/adrc/zm77/software/zmnebula

# For general analysis
conda activate /hpc/group/adrc/zm77/software/conda_envs/zmsc
```

## Contact

- **Zhaohui Man** (zm77@duke.edu) - Computational analysis
- **Dr. Michael Lutz** - Co-investigator
- **Dr. Ornit Chiba-Falek** - Principal Investigator

Duke University School of Medicine  
Department of Neurology, Division of Translational Brain Sciences
