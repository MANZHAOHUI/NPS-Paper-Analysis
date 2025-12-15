# Slide 11: Pathway Analysis - Microglia AD+MDD

## Description
Metascape pathway analysis for down-regulated genes in microglia from AD cohort (MDD vs no MDD comparison).

## Scripts in this folder
- `14_AD_DEP_cell_type_subset_FDR.R` - Generates DEG lists for Metascape input

## External Tool
- **Metascape:** https://metascape.org

## Data Files (DCC paths)

### Input
- `/objects/nebula_results_AD_DEPR/LOAD_DEPR_Normal_Microglia*_filtered_two_step_FDR.csv`

### Output from Metascape
- `HeatmapSelectedGO.png` - Pathway enrichment heatmap

## Analysis Steps

1. **Extract down-regulated genes:**
   ```r
   down_genes <- degs[degs$log2FC < -0.2 & degs$FDR_Adj_p_val < 0.1, "gene"]
   ```

2. **Submit to Metascape:**
   - Go to https://metascape.org
   - Upload gene list
   - Select species: Homo sapiens
   - Run Express Analysis

3. **Download results:**
   - HeatmapSelectedGO.png
   - Enrichment tables

## Key Pathways Identified (Down-regulated in MDD)

| Pathway | Relevance |
|---------|-----------|
| **PPAR signaling pathway** | Metabolic regulation, inflammation |
| **Interferon alpha/beta signaling** | Neuroinflammation, immune response |
| **VEGFA/VEGFR2 signaling** | Vascular function, neuroprotection |

## Biological Significance

### PPAR Signaling
- Regulates lipid metabolism
- Anti-inflammatory effects
- Down-regulation may contribute to metabolic dysfunction in depression

### Interferon Signaling
- Key mediator of neuroinflammation
- Links immune system to brain function
- Altered in both AD and depression

### VEGF Signaling
- Promotes angiogenesis and neuroprotection
- Important for blood-brain barrier integrity
- Dysregulation implicated in cognitive decline

## Notes
- Focus on **down-regulated** genes (MDD relative to no MDD)
- Microglial dysfunction is central to both AD pathophysiology and depression
- These pathways represent potential therapeutic targets
