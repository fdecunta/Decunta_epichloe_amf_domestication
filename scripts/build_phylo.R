#!/usr/bin/env Rscript

# Build the time-calibrated Poaceae phylogeny for the 11 host grass species in
# the main analysis (variable == "total") using V.PhyloMaker2's
# GBOTB.extended.WP backbone (Jin & Qian 2022; Smith & Brown 2018) under
# Scenario 3 ("S3").
#

library(ape)
library(V.PhyloMaker2)

# 1. Read dataset and extract unique host species where variable == "total"
dat <- read.csv("data/data_Decunta2026.csv", stringsAsFactors = FALSE)
spp <- sort(unique(trimws(dat$host_sp[dat$variable == "total"])))
stopifnot(length(spp) == 11L)

sp_list <- data.frame(
  species = spp,
  genus   = sub(" .*$", "", spp),
  family  = "Poaceae",
  stringsAsFactors = FALSE
)

# 2. Construct phylogeny with V.PhyloMaker2 (GBOTB.extended.WP, Scenario 3)
res <- V.PhyloMaker2::phylo.maker(
  sp.list   = sp_list,
  tree      = GBOTB.extended.WP,
  nodes     = nodes.info.1.WP,
  scenarios = "S3"
)

tr <- res$scenario.3
if (is.null(tr)) {
  stop("V.PhyloMaker2::phylo.maker() did not return scenario.3")
}

# 3. Fix tiny (~1e-6 Myr) ultrametric rounding drift on terminal tip edges
n_tips <- ape::Ntip(tr)
tip_depths <- ape::node.depth.edgelength(tr)[seq_len(n_tips)]
drift_before <- max(tip_depths) - min(tip_depths)
if (drift_before > 1e-4) {
  stop(sprintf("Unexpectedly large non-ultrametric drift: %.6g Myr", drift_before))
}

target_height <- max(tip_depths)
tip_edge_idx <- match(seq_len(n_tips), tr$edge[, 2])
tr$edge.length[tip_edge_idx] <- tr$edge.length[tip_edge_idx] + (target_height - tip_depths)

# 4. Verify tip labels, binary topology, and ultrametricity
stopifnot(
  setequal(gsub("_", " ", tr$tip.label), spp),
  ape::is.binary(tr),
  ape::is.ultrametric(tr, tol = 1e-12)
)

# 5. Write Newick tree with full precision so re-reading preserves ultrametricity
out_path <- "data/phylo_VPhyloMaker2.tre"
ape::write.tree(tr, file = out_path, digits = 15)

# Confirm the written tree round-trips cleanly
tr_check <- ape::read.tree(out_path)
stopifnot(
  setequal(gsub("_", " ", tr_check$tip.label), spp),
  ape::is.binary(tr_check),
  ape::is.ultrametric(tr_check, tol = 1e-12)
)

# 6. Print confirmation summary
tree_height <- max(ape::node.depth.edgelength(tr_check)[seq_len(ape::Ntip(tr_check))])
cat("=== V.PhyloMaker2 Phylogeny Summary ===\n")
cat("Output file:       ", out_path, "\n", sep = "")
cat("n_tips:            ", ape::Ntip(tr_check), "\n", sep = "")
cat("Tree height (Myr): ", sprintf("%.6f", tree_height), "\n", sep = "")
cat("Pre-fix drift:     ", sprintf("%.3e", drift_before), " Myr\n", sep = "")
cat("is.binary:         ", ape::is.binary(tr_check), "\n", sep = "")
cat("is.ultrametric:    ", ape::is.ultrametric(tr_check, tol = 1e-12), " (tol = 1e-12)\n", sep = "")
cat("\nPhylogenetic correlation matrix (rounded to 3 decimals):\n")
print(round(ape::vcv(tr_check, corr = TRUE), 3))
