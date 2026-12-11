# ============================================================
# Praxistest PMM - 9. Dezember 2026
# Aufgabe 1: Teiglinge in der Bäckerei
#
# Sollgewicht 80 g, Toleranz ± 1,5 g
# => in Toleranz: 78,5 g bis 81,5 g (Grenzen eingeschlossen)
# ============================================================

# ---------- 1. Einlesen -------------------------------------
# Die Datei ist mit Semikolon getrennt und verwendet das
# Dezimalkomma. read.csv2 passt beides automatisch an.
d <- read.csv2(
  "daten/teiglinge.csv",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)

# Kontrolle: R kann Zahlen bei falschem Trennzeichen ohne
# Fehlermeldung falsch einlesen, deshalb die ersten Zeilen
# und den Spaltentyp prüfen.
print(head(d, 10))
str(d)

stopifnot(is.numeric(d$gewicht_g))

cat("\nAnzahl Wägungen:", nrow(d), "\n")
cat("Fehlende Gewichte (NA):", sum(is.na(d$gewicht_g)), "\n")

# ---------- 2. Spalte is_ok ---------------------------------
# Fehlende Gewichte bleiben NA.
d$is_ok <- ifelse(
  is.na(d$gewicht_g),
  NA_character_,
  ifelse(
    d$gewicht_g >= 78.5 & d$gewicht_g <= 81.5,
    "in_Toleranz",
    "ausserhalb"
  )
)

# Reihenfolge der Stufen wie in der Excel-Vorlage:
# Spalte B = ausserhalb, Spalte C = in_Toleranz
d$is_ok <- factor(d$is_ok, levels = c("ausserhalb", "in_Toleranz"))

# ---------- 3. Kreuztabelle und Chi-Quadrat-Test ------------
cat("\n=== Kreuztabelle Backlinie × is_ok ===\n")
kreuztabelle <- table(d$linie, d$is_ok)
print(kreuztabelle)
cat("\nZeilensummen: ", rowSums(kreuztabelle), "\n")
cat("Spaltensummen:", colSums(kreuztabelle), "\n")
cat("Gesamtzahl:  ", sum(kreuztabelle), "\n")

cat("\n=== Chi-Quadrat-Test ===\n")
test <- chisq.test(kreuztabelle)
print(test)

cat("\n=== Erwartete Häufigkeiten ===\n")
print(round(test$expected, 4))

cat("\n=== Abweichungen (beobachtet - erwartet) ===\n")
print(round(test$observed - test$expected, 4))

cat("\n=== Zellbeiträge (Abweichung² / erwartet) ===\n")
print(round((test$observed - test$expected)^2 / test$expected, 4))

cat("\nX² =", round(as.numeric(test$statistic), 4),
    "| df =", as.numeric(test$parameter),
    "| p-Wert =", signif(test$p.value, 6), "\n")

# ---------- 4. Ergebnisse speichern -------------------------
dir.create("ergebnisse", showWarnings = FALSE)

write.csv2(
  {
    kreuz_df <- as.data.frame.matrix(kreuztabelle)
    cbind(Linie = rownames(kreuz_df), kreuz_df)
  },
  "ergebnisse/kreuztabelle.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

con <- file("ergebnisse/chisq_test.txt", open = "wt", encoding = "UTF-8")
sink(con)
cat("Chi-Quadrat-Test: Backlinie x is_ok\n")
cat("Sollgewicht 80 g, Toleranz +/- 1,5 g (78,5 bis 81,5 g)\n\n")
print(test)
cat("\nX2 =", round(as.numeric(test$statistic), 4),
    "| df =", as.numeric(test$parameter),
    "| p-Wert =", signif(test$p.value, 6), "\n")
sink()
close(con)

# ---------- 5. Aufgabe 3: p-Wert bei anderem df -------------
cat("\n=== Aufgabe 3: gleiches X², anderes df ===\n")
cat("p-Wert mit df = 1:", signif(pchisq(test$statistic, df = 1, lower.tail = FALSE), 6), "\n")
cat("p-Wert mit df = 3:", signif(test$p.value, 6), "\n")
cat("p-Wert mit df = 6:", signif(pchisq(test$statistic, df = 6, lower.tail = FALSE), 6), "\n")

cat("\n=== Aufgabe 3b: verdoppelte Häufigkeiten ===\n")
test_doppelt <- chisq.test(kreuztabelle * 2)
print(test_doppelt)
cat("X² doppelt =", round(as.numeric(test_doppelt$statistic), 4),
    "| df =", as.numeric(test_doppelt$parameter),
    "| p-Wert =", signif(test_doppelt$p.value, 6), "\n")
