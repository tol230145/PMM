# 2026-11-08 — Read/Write: Excel einlesen, CSV schreiben
#
# Aufgabe:
#   - Excel-Datei in data/ erzeugen bzw. kopieren
#   - mit readxl::read_excel() in eine R-Datenstruktur laden
#   - die Daten mit write_csv() nach output/ schreiben
#
# Ausfuehren im RStudio-Projekt 2026-11-08_chisq:
#   source("scripts/analyse.R")

library(readxl)

# --- 1. Excel einlesen ---------------------------------------------------
daten <- read_excel("data/betriebsdaten.xlsx")

cat("Dimensionen:\n")
print(dim(daten))
cat("\nStruktur:\n")
str(daten)
cat("\nErste Zeilen:\n")
print(head(daten))

# --- 2. Kennzahlen je Maschine ------------------------------------------
kennzahlen <- do.call(rbind, lapply(sort(unique(daten$maschine)), function(m) {
  x <- daten$masse_mm[daten$maschine == m]
  data.frame(
    maschine = m,
    n = sum(!is.na(x)),
    mittel = round(mean(x, na.rm = TRUE), 6),
    s = round(sd(x, na.rm = TRUE), 6)
  )
}))

cat("\nKennzahlen je Maschine:\n")
print(kennzahlen, row.names = FALSE)

# --- 3. CSV schreiben ----------------------------------------------------
dir.create("output", showWarnings = FALSE)

# readr::write_csv mit base-R-Fallback, falls readr/bit64 blockiert ist
write_csv_safe <- function(x, path) {
  ok <- FALSE
  if (requireNamespace("readr", quietly = TRUE)) {
    ok <- tryCatch({
      readr::write_csv(x, path)
      TRUE
    }, error = function(e) FALSE)
  }
  if (!ok) {
    write.csv(x, path, row.names = FALSE)
  }
  invisible(path)
}

write_csv_safe(daten, "output/betriebsdaten.csv")
write_csv_safe(kennzahlen, "output/kennzahlen.csv")

cat("\nGeschrieben:\n")
cat("  output/betriebsdaten.csv\n")
cat("  output/kennzahlen.csv\n")
