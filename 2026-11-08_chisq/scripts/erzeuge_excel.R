# 2026-11-08 — Excel-Datei erzeugen (optional, fuer die Reproduzierbarkeit)
#
# Die Datei data/betriebsdaten.xlsx wird aus den bereits vorhandenen
# Betriebsdaten erzeugt. Einmalig ausfuehren im Projektordner:
#   source("scripts/erzeuge_excel.R")
#
# Dafuer wird das Paket writexl benoetigt:
#   install.packages("writexl")

if (!requireNamespace("writexl", quietly = TRUE)) {
  install.packages("writexl")
}

library(writexl)

daten <- read.csv("../2026-11-06_rbasics_chisq/data/betriebsdaten.csv")

dir.create("data", showWarnings = FALSE)
write_xlsx(daten, "data/betriebsdaten.xlsx")

cat("Geschrieben: data/betriebsdaten.xlsx\n")
