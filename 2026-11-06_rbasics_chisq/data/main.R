# 2026-11-06 — R-Basics & Chi-Quadrat-Test
#
# Ausfuehren im RStudio-Projekt 2026-11-06_rbasics_chisq
# (Working Directory = Projektordner) oder ueber main.R im Projektroot.

daten <- read.csv("data/betriebsdaten.csv")

# Toleranz: Sollmass 10,00 mm, +/- 0,15 mm
daten$iok <- ifelse(
  is.na(daten$masse_mm), NA,
  ifelse(round(abs(daten$masse_mm - 10), 10) > 0.15,
         "ausserhalb", "in_Toleranz")
)

# --- 1. Kreuztabelle -----------------------------------------------------
cat("Kreuztabelle Maschine x Toleranz\n")
cat("================================\n")
tab <- table(daten$maschine, daten$iok)
print(tab)
cat("Gueltige Messungen:", sum(tab), " (4 fehlende Werte -> NA)\n\n")

# --- 2. Erwartete Haeufigkeiten und Beitraege ---------------------------
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)

cat("Erwartete Haeufigkeiten unter H0\n")
cat("================================\n")
print(round(erwartet, 4))

beitraege <- (tab - erwartet)^2 / erwartet
cat("\nBeitraege zur Chi-Quadrat-Statistik\n")
cat("===================================\n")
print(round(beitraege, 4))
cat("Summe der Beitraege (alle Zellen):", round(sum(beitraege), 4), "\n")
cat("Summe nur Spalte 'ausserhalb':",
    round(sum(beitraege[, "ausserhalb"]), 4), "\n\n")

# --- 3. Unabhaengigkeitstest --------------------------------------------
cat("Chi-Quadrat-Unabhaengigkeitstest\n")
cat("================================\n")
res <- chisq.test(tab)
print(res)

cat("\nFisher-Exakt-Test\n")
cat("=================\n")
print(fisher.test(tab))

# --- 4. Anpassungstest je Maschine (Sollquote 10 % Ausschuss) -----------
cat("\nAnpassungstest je Maschine gegen 10 % Ausschuss\n")
cat("===============================================\n")

d <- daten[!is.na(daten$masse_mm), ]
quoten <- data.frame(
  maschine = names(table(d$maschine)),
  n = as.vector(table(d$maschine)),
  aus = as.vector(tapply(d$iok == "ausserhalb", d$maschine, sum))
)
quoten$in_toleranz <- quoten$n - quoten$aus
print(quoten, row.names = FALSE)

anpassung <- list()
for (i in seq_len(nrow(quoten))) {
  q <- quoten[i, ]
  cat("\nMaschine", q$maschine, "\n")
  anpassung[[q$maschine]] <- suppressWarnings(
    chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1))
  )
  print(anpassung[[q$maschine]])
}

# Exakte Alternative, weil die erwarteten Ausschuss-Haeufigkeiten < 5 sind
cat("\nExakte Binomialtests (Alternative zu den Anpassungstests)\n")
cat("=========================================================\n")
for (i in seq_len(nrow(quoten))) {
  q <- quoten[i, ]
  cat("\nMaschine", q$maschine, ": 0 / n =", q$aus, "/", q$n, "\n")
  print(binom.test(q$aus, q$n, p = 0.1))
}

# --- 5. Ergebnisse als Dateien sichern ----------------------------------
dir.create("ergebnisse", showWarnings = FALSE)

# Hilfsfunktion: readr::write_csv, mit base-R-Fallback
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

kreuz <- cbind(maschine = rownames(as.data.frame.matrix(tab)),
               as.data.frame.matrix(tab))
write_csv_safe(kreuz, "ergebnisse/kreuztabelle.csv")

erwartet_df <- cbind(maschine = rownames(erwartet),
                     as.data.frame.matrix(round(erwartet, 4)))
write_csv_safe(erwartet_df, "ergebnisse/erwartet.csv")

chisq_df <- data.frame(
  test = "Pearson Chi-Quadrat (Unabhaengigkeit)",
  X2 = as.numeric(res$statistic),
  df = as.numeric(res$parameter),
  p_wert = as.numeric(res$p.value)
)
write_csv_safe(chisq_df, "ergebnisse/chisq.csv")

cat("\nDateien geschrieben:\n")
cat("  ergebnisse/kreuztabelle.csv\n")
cat("  ergebnisse/erwartet.csv\n")
cat("  ergebnisse/chisq.csv\n")
