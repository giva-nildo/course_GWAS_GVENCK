#################################
### LD decay plotting in GWASpoly
#################################
# Givanildo Rodrigues da Silva
# 28/06/2026


data_gwaspoly <- read.GWASpoly(
  ploidy = 2,
  pheno.file = "C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia2/data/phenotype.csv",
  geno.file = "C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia2/geno_new.csv",
  format = "numeric",
  n.traits = 1,
  delim = ","
)

data_gwaspoly

p_gwaspoly <- LD.plot(
  data = data_gwaspoly,
  max.pair = 10000,
  dof = 8,
  max.loci = NULL,
  position = "bp"
)

p_gwaspoly

gb <- ggplot_build(p_gwaspoly)

candidate_layers <- gb$data[
  sapply(gb$data, function(z) all(c("x", "y") %in% names(z)))
]

ld_curve_gwaspoly <- candidate_layers[[which.max(sapply(candidate_layers, nrow))]]

r2.line <- 0.1

ld_decay_distance_gwaspoly <- ld_curve_gwaspoly$x[
  which.min(abs(ld_curve_gwaspoly$y - r2.line))
]

ld_decay_distance_gwaspoly

#like in the Pelikan and Goldman 2025
p_gwaspoly + xlim(0,10)

p_gwaspoly +
  geom_hline(
    yintercept = r2.line,
    linetype = "dashed"
  ) +
  geom_vline(
    xintercept = ld_decay_distance_gwaspoly,
    linetype = "dotted"
  ) +
  coord_cartesian(xlim = c(0, 10))


