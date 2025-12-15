# Script to fix CellChat heatmaps for Normal_DEPR analysis
# This script loads saved CellChat objects and regenerates heatmaps with proper formatting

# Load libraries
.libPaths(c(.libPaths(), '/hpc/group/adrc/zm77/software/conda_envs', '/hpc/group/adrc/zm77/r_packages'))
library(CellChat)
library(ggplot2)

# Set directories
base_dir <- '/hpc/group/adrc/zm77/LUTZ.MDD/ROSMAP.BIG.10032024/new.analysis.03112025/objects'
out_dir <- file.path(base_dir, 'cellchat_Normal_DEPR')

# Check if the directory exists, if not try AD_DEPR directory
if (!file.exists(file.path(out_dir, 'Normal_DEPR_vs_Normal.cellchat.rds'))) {
  stop("Normal_DEPR_vs_Normal.cellchat.rds not found. Please run the Normal_DEPR CellChat analysis first.")
}

# Load the merged CellChat object
setwd(out_dir)
cellchat <- readRDS('Normal_DEPR_vs_Normal.cellchat.rds')

print("Loaded merged CellChat object")
print(cellchat)

# Regenerate heatmap for differential number of interactions
print("Generating differential number of interactions heatmap...")
png(filename = 'Normal_DEPR_vs_Normal.cc.diff.number.inter.heatmap_FIXED.png', 
    width = 3500, height = 3500, res = 300)

# Set larger margins to accommodate labels
par(mar = c(12, 12, 6, 6), mgp = c(3, 1, 0))

# Create heatmap with adjusted parameters
gg1 <- netVisual_heatmap(cellchat, 
                         comparison = c(1,2), 
                         font.size = 14,           # Larger font size
                         font.size.title = 16,     # Larger title font
                         angle.x = 45,             # Rotate x-axis labels
                         angle.y = 0,              # Keep y-axis horizontal
                         vjust.x = 1,              # Adjust vertical justification
                         hjust.x = 1)              # Adjust horizontal justification
print(gg1)
dev.off()

# Regenerate heatmap for differential interaction strength
print("Generating differential interaction strength heatmap...")
png(filename = 'Normal_DEPR_vs_Normal.cc.diff.inter.strength.heatmap_FIXED.png', 
    width = 3500, height = 3500, res = 300)

# Set larger margins to accommodate labels
par(mar = c(12, 12, 6, 6), mgp = c(3, 1, 0))

# Create heatmap with adjusted parameters
gg2 <- netVisual_heatmap(cellchat, 
                         measure = "weight",       # Interaction strength
                         comparison = c(1,2), 
                         font.size = 14,           # Larger font size
                         font.size.title = 16,     # Larger title font
                         angle.x = 45,             # Rotate x-axis labels
                         angle.y = 0,              # Keep y-axis horizontal
                         vjust.x = 1,              # Adjust vertical justification
                         hjust.x = 1)              # Adjust horizontal justification
print(gg2)
dev.off()

# Alternative approach: Try with ComplexHeatmap parameters if CellChat uses it
print("Trying alternative heatmap approach...")

# For differential number of interactions
png(filename = 'Normal_DEPR_vs_Normal.cc.diff.number.inter.heatmap_ALT.png', 
    width = 4000, height = 4000, res = 350)

# Extra large margins
par(mar = c(15, 15, 8, 8), cex = 1.2)

# Generate heatmap
gg1_alt <- netVisual_heatmap(cellchat, 
                             comparison = c(1,2),
                             font.size = 16,
                             font.size.title = 18)
print(gg1_alt)
dev.off()

# For differential interaction strength
png(filename = 'Normal_DEPR_vs_Normal.cc.diff.inter.strength.heatmap_ALT.png', 
    width = 4000, height = 4000, res = 350)

# Extra large margins
par(mar = c(15, 15, 8, 8), cex = 1.2)

# Generate heatmap
gg2_alt <- netVisual_heatmap(cellchat, 
                             measure = "weight",
                             comparison = c(1,2),
                             font.size = 16,
                             font.size.title = 18)
print(gg2_alt)
dev.off()

print("Heatmap regeneration complete!")
print("Generated files:")
print("- Normal_DEPR_vs_Normal.cc.diff.number.inter.heatmap_FIXED.png")
print("- Normal_DEPR_vs_Normal.cc.diff.inter.strength.heatmap_FIXED.png")
print("- Normal_DEPR_vs_Normal.cc.diff.number.inter.heatmap_ALT.png")
print("- Normal_DEPR_vs_Normal.cc.diff.inter.strength.heatmap_ALT.png")