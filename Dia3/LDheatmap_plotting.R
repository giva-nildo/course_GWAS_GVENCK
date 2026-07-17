#######################################################
### Plottando o LD do cromossomo utilizando o LDheatmap
#######################################################
#Givanildo Rodrigues da Silva
#29/06/2026

# install.packages("remotes")
remotes::install_github("SFUStatgen/LDheatmap")

library(dplyr)
library(LDheatmap)
library(grid)


myGD <- read.csv("Dia2/data/geno_numeric.csv")
myGM <- read.csv("Dia2/data/map.csv")

#preparar a matriz genotipica
G_mat <- myGD[,2:10238]

#escolher o SNP principal
lead_snp <- "Chr02_55158230"
#ou
lead_snp <- snps_2plus$SNP[1]

#pegar a posicao dele no mapa genetico
lead_info <- myGM %>%
  filter(SNP == lead_snp)

lead_info

#GUardar chr e pos
chr_now <- lead_info$Chr[1]
pos_now <- lead_info$Pos[1]


#Definir a janela (baseado no r2 determinado pelos autores sendo de (r2 = 0.1) foi de ~ 650 kb)
window_bp <- 2000000

#filtrar os SNPs baseado no intervalo
region_map <- myGM %>%
  filter(
    Chr == chr_now,
    Pos >= pos_now - window_bp,
    Pos <= pos_now + window_bp,
    SNP %in% colnames(G_mat)
  ) %>%
  arrange(Pos)

#Obtendo os SNPs do intervalo
G_region <- G_mat[, region_map$SNP, drop = FALSE]

#LD matrix
LD_mat <- cor(
  G_region,
  use = "pairwise.complete.obs"
)^2

#Plotar o LDheatmap
G_region <- as.matrix(G_region)
LDheatmap(
  gdat = LD_mat,
  genetic.distances = region_map$Pos,
  distances = "physical",
  LDmeasure = "r",
  title = paste0("LD heatmap around ", lead_snp),
  SNP.name = lead_snp,
  add.map = TRUE,
  add.key = TRUE,
  flip = TRUE,
  color = heat.colors(20),
  geneMapLabelX = 0.45,
  geneMapLabelY = 0.50,
  geneMapLocation = 0.08
)

