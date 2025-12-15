# Slide 7: Pathway Analysis - Glutamatergic AD+MDD

## Description
Metascape pathway analysis heatmaps showing enriched pathways for up-regulated and down-regulated DEGs in glutamatergic neurons from the AD cohort (MDD vs no MDD comparison).

## Scripts in this folder
- `14_AD_DEP_cell_type_subset_FDR.R` - Generates DEG lists for Metascape input

## External Tool
- **Metascape:** https://metascape.org

## Data Files (DCC paths)

### Input
- `/objects/nebula_results_AD_DEPR/LOAD_DEPR_Normal_Glutamatergic*_filtered_two_step_FDR.csv`

### Output from Metascape
- `HeatmapSelectedGO.png` - Pathway enrichment heatmap

## Analysis Steps

1. **Extract up-regulated genes:**
   ```r
   up_genes <- degs[degs$log2FC > 0.2 & degs$FDR_Adj_p_val < 0.1, "gene"]
   ```

2. **Extract down-regulated genes:**
   ```r
   down_genes <- degs[degs$log2FC < -0.2 & degs$FDR_Adj_p_val < 0.1, "gene"]
   ```

3. **Submit to Metascape:**
   - Go to https://metascape.org
   - Upload gene list(s)
   - Select species: Homo sapiens
   - Run Express Analysis

4. **Download results:**
   - HeatmapSelectedGO.png
   - Enrichment tables (CSV)

## Key Pathways Identified

### Down-regulated Pathways (MDD vs no MDD in AD)
- **AP-1 (Activator Protein 1) pathway** - Transcription factors regulating stress response
- **MAPK signaling** - Intersects with AP-1
- Pathways involved in:
  - Apoptosis regulation
  - Inflammation
  - Neuronal stress response

### Up-regulated Pathways
- Epigenetic regulation of gene expression
- Chromatin remodeling

## Biological Significance
AP-1 pathway components are transcription factors that respond to:
- Stress stimuli
- Cytokines
- Growth factors

Implicated in both AD and MDD pathophysiology through regulation of:
- Apoptosis
- Inflammation
- Synaptic plasticity
