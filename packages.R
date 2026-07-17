#################################################################
# Instalação dos pacotes usados nos scripts do minicurso de GWAS
#################################################################
#Script elaborado utilizando ChatGPT baseado nos scripts do minicurso

############################################################
# 1. Configurar repositório CRAN
############################################################

#options(repos = c(CRAN = "https://cloud.r-project.org"))

############################################################
# 2. Função auxiliar para instalar pacotes do CRAN
############################################################

install_if_missing <- function(pkgs) {
  pkgs_missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]

  if (length(pkgs_missing) > 0) {
    message("Instalando pacotes do CRAN: ", paste(pkgs_missing, collapse = ", "))
    install.packages(pkgs_missing, dependencies = TRUE)
  } else {
    message("Todos os pacotes do CRAN já estão instalados.")
  }
}

############################################################
# 3. Pacotes disponíveis via CRAN
############################################################
# Observação:
# O pacote grid é usado em LDheatmap_plotting.R, mas já faz parte da
# instalação base/recomendada do R; portanto, não precisa ser baixado.

cran_pkgs <- c(
  "readxl",
  "dplyr",
  "tidyr",
  "ggplot2",
  "readr",
  "lubridate",
  "metan",
  "lme4",
  "lmerTest",
  "vcfR",
  "writexl",
  "AGHmatrix",
  "withr",
  "remotes",
  "devtools"
)

install_if_missing(cran_pkgs)

############################################################
# 4. Função auxiliar para instalar pacotes do GitHub
############################################################
# Importante:
# No Windows, para instalar pacotes do GitHub que precisem de compilação,
# pode ser necessário instalar o Rtools:
# https://cran.r-project.org/bin/windows/Rtools/

install_github_if_missing <- function(pkg, repo) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    message("Instalando ", pkg, " a partir de ", repo)
    remotes::install_github(
      repo,
      dependencies = TRUE,
      upgrade = "never",
      build_vignettes = FALSE
    )
  } else {
    message(pkg, " já está instalado.")
  }
}

############################################################
# 5. Pacotes instalados via GitHub
############################################################

github_pkgs <- c(
  "GWASpoly"  = "jendelman/GWASpoly",
  "fastqcr"   = "kassambara/fastqcr",
  "snpReady"  = "italo-granato/snpReady",
  "GAPIT"     = "jiabowang/GAPIT",
  "LDheatmap" = "SFUStatgen/LDheatmap"
)

invisible(
  mapply(
    FUN = install_github_if_missing,
    pkg = names(github_pkgs),
    repo = github_pkgs
  )
)

############################################################
# 6. Conferir se os pacotes principais carregam corretamente
############################################################

packages_to_check <- c(
  cran_pkgs,
  names(github_pkgs),
  "grid"
)

check_packages <- function(pkgs) {
  status <- data.frame(
    pacote = pkgs,
    instalado = vapply(pkgs, requireNamespace, logical(1), quietly = TRUE),
    stringsAsFactors = FALSE
  )

  print(status)

  if (any(!status$instalado)) {
    warning(
      "Alguns pacotes não foram instalados corretamente: ",
      paste(status$pacote[!status$instalado], collapse = ", ")
    )
  } else {
    message("Todos os pacotes necessários foram encontrados.")
  }

  invisible(status)
}

check_packages(packages_to_check)

############################################################
# 7. Observação específica sobre GAPIT
############################################################
# Caso a instalação do pacote GAPIT pelo GitHub apresente erro,
# uma alternativa usada no script do Dia 2 é carregar diretamente
# as funções do GAPIT com:
#
# source("http://zzlab.net/GAPIT/gapit_functions.txt")
#
# Essa alternativa não instala o pacote, apenas carrega as funções
# diretamente na sessão atual do R.
############################################################
