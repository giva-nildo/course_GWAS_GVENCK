############################
### Running o primeiro GWAS
############################
# Dados obtidos de Pelikan and Goldman, 2025 (10.1002/tpg2.70014)

library(GAPIT)

# A caracteristica BLUE (solidos soluveis total)
myY <- read.csv("C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia2/Day2-final/data/phenotype.csv")

# matriz de marcadores
myGD <- read.csv("C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia2/Day2-final/data/geno_numeric.csv")
#GD <- metan::column_to_rownames(GD, var = "ID")

# mapa genetico
myGM <- read.csv("C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia2/Day2-final/data/map.csv")

#criando um diretorio novo
dir.create("C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia0/gapit/GLM", recursive = TRUE, showWarnings = FALSE)
withr::with_dir("C:/Users/givan/OneDrive/Área de Trabalho/Repositorios/GWAS_course/Dia0/gapit/GLM", {
  
  # GLM: modelo naive
  myGAPIT_GLM <- GAPIT(
    Y = myY,
    GD = myGD,
    GM = myGM,
    PCA.total = 0,
    model = "GLM",
    file.output = TRUE
  )
})
