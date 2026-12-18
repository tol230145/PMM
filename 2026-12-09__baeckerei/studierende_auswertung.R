# ============================================================
# Praxistest PMM - 9. Dezember 2026
# Aufgabe 4: Studierende in Österreich
#
# Gleiche Auswertung wie im Original-Skript `studierende.R`.
# Hier werden readr, dplyr und tidyr einzeln geladen, weil
# `library(tidyverse)` auf diesem Rechner an lubridate scheitert
# (Windows-Richtlinie blockiert lubridate.dll).
# ============================================================

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
})

# 1. Einlesen: ":" steht für einen fehlenden Wert
studierende <- read_csv("daten/studierende.csv", na = ":", show_col_types = FALSE)

# 2. Bereinigen: Zeilen ohne Wert und Fächer ohne Studierende fallen weg
sauber <- studierende |>
  filter(!is.na(anzahl), anzahl > 0)

# 3. Kreuztabelle: 10 Fachrichtungen x 6 Spalten
#    (Bachelor, Master, Doktorat - jeweils weiblich und männlich)
breit <- sauber |>
  pivot_wider(names_from = c(abschluss, geschlecht), values_from = anzahl)

cat("\n========== 1. Kreuztabelle (Anzahl Studierende) ==========\n")
print(as.data.frame(breit), width = 200, row.names = FALSE)

# 4. Chi-Quadrat-Test: Nur die Zahlen, ohne die Spalte fach
test <- chisq.test(select(breit, -fach))

cat("\n========== 2. Chi-Quadrat-Test ==========\n")
print(test)

# 5. Frauenanteil je Fachrichtung und Abschluss (in Prozent)
anteile <- breit |>
  mutate(
    Bachelor = round(100 * Bachelor_weiblich / (Bachelor_weiblich + `Bachelor_männlich`), 1),
    Master   = round(100 * Master_weiblich   / (Master_weiblich   + `Master_männlich`),   1),
    Doktorat = round(100 * Doktorat_weiblich / (Doktorat_weiblich + `Doktorat_männlich`), 1)) |>
  select(fach, Bachelor, Master, Doktorat)

cat("\n========== 3. Frauenanteil in Prozent ==========\n")
print(as.data.frame(anteile), width = 200, row.names = FALSE)

# 6. Abweichungen (standardisierte Residuen), wie im Original auf 1 Stelle gerundet
cat("\n========== 4. Abweichungen (residuen) ==========\n")
print(round(test$residuals, 1))
