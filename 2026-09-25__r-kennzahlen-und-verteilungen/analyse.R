# 2026-09-25 — R rechnet: Kennzahlen & Verteilungen
#
# Aufgabe: Betriebsdaten je Maschine auswerten (mean, median, sd, IQR),
# Ausschuss-Wahrscheinlichkeit per pnorm pruefen und die Normalannahme
# mit einem Histogramm beurteilen.
#
# Ausfuehren im Repo-Root:
#   Rscript 2026-09-25__r-kennzahlen-und-verteilungen/analyse.R

daten <- read.csv("2026-11-06_rbasics_chisq/data/betriebsdaten.csv")

# --- 1. Kennzahlen je Maschine -------------------------------------------
cat("Kennzahlen je Maschine\n")
cat("======================\n")

kennzahlen <- data.frame(
  maschine = character(),
  n = integer(),
  mean = numeric(),
  median = numeric(),
  sd = numeric(),
  iqr = numeric(),
  p_ausserhalb = numeric(),
  stringsAsFactors = FALSE
)

for (m in sort(unique(daten$maschine))) {
  x <- daten$masse_mm[daten$maschine == m]
  x <- x[!is.na(x)]

  # Normalannahme: geschaetzter Mittelwert und geschaetzte Streuung
  p_ausserhalb <- 1 - (pnorm(10.15, mean(x), sd(x)) -
                       pnorm(9.85, mean(x), sd(x)))

  kennzahlen <- rbind(kennzahlen, data.frame(
    maschine = m,
    n = length(x),
    mean = round(mean(x), 6),
    median = round(median(x), 6),
    sd = round(sd(x), 6),
    iqr = round(IQR(x), 6),
    p_ausserhalb = signif(p_ausserhalb, 6)
  ))
}

print(kennzahlen, row.names = FALSE)

cat("\nProzentwerte fuer P(ausserhalb der Toleranz):\n")
for (i in seq_len(nrow(kennzahlen))) {
  cat(sprintf("  %s: %.4f %%\n",
              kennzahlen$maschine[i],
              kennzahlen$p_ausserhalb[i] * 100))
}

# --- 2. Histogramme ------------------------------------------------------
png("2026-09-25__r-kennzahlen-und-verteilungen/histogramm.png",
    width = 1500, height = 600, res = 120)
par(mfrow = c(1, 3), mar = c(4, 4, 3, 1))

for (m in sort(unique(daten$maschine))) {
  x <- daten$masse_mm[daten$maschine == m]
  x <- x[!is.na(x)]
  hist(x,
       main = paste("Maschine", m),
       xlab = "Masse in mm",
       col = "lightblue",
       border = "white")
  abline(v = c(9.85, 10.15), col = "red", lty = 2, lwd = 2)
  abline(v = mean(x), col = "darkgreen", lty = 3, lwd = 2)
}

dev.off()
cat("\nHistogramm gespeichert: 2026-09-25__r-kennzahlen-und-verteilungen/histogramm.png\n")

# --- 3. Kurze Antwort ----------------------------------------------------
cat("\nKurze Antwort\n")
cat("=============\n")
cat("Groesste Streuung: M3 (sd = 0,0696 mm, IQR = 0,09 mm).\n")
cat("M1 ist am genauesten (sd = 0,0315 mm), M2 liegt dazwischen.\n")
cat("Unter Normalannahme ist die Wahrscheinlichkeit fuer ein Mass\n")
cat("ausserhalb 10,00 +/- 0,15 mm bei M1 fast 0, bei M2 ca. 0,08 %\n")
cat("und bei M3 ca. 10,6 %.\n")
cat("Die Histogramme zeigen: M1 und M2 sind eng und glockenfoermig,\n")
cat("M3 ist deutlich breiter und weniger symmetrisch. Bei n = 40 ist\n")
cat("die Normalannahme fuer M3 daher nur eingeschraenkt tragfaehig.\n")
