# 2026-10-02 — n ueber k, Binomialverteilung und R-Einstieg
#
# Aufgabe bis zum naechsten Mal:
#   1. sd(x) und var(x) an einer eigenen Zahlenliste ausprobieren.
#   2. Erklaeren, warum var()/sd() durch n-1 teilen.
#   4. dbinom(2, size = 5, prob = 0.2) und choose(5, 2) nachrechnen.
#
# Ausfuehren im Repo-Root:
#   Rscript 2026-10-02-binomialkoeffizient-pascalsches-dreieck/analyse.R

x <- c(12.3, 12.5, 11.9, 12.8, 12.1, 12.4, 12.0)

cat("Eigene Zahlenliste\n")
cat("==================\n")
print(x)
cat("mean   =", mean(x), "\n")
cat("median =", median(x), "\n")
cat("sd     =", sd(x), "\n")
cat("var    =", var(x), "\n")
cat("sqrt(var(x)) =", sqrt(var(x)), "\n\n")

n <- length(x)
cat("Division durch n bzw. n-1\n")
cat("=========================\n")
cat("var mit n   =", var(x) * (n - 1) / n, "\n")
cat("var mit n-1 =", var(x), "\n")
cat("Differenz   =", var(x) - var(x) * (n - 1) / n, "\n\n")

cat("Binomialverteilung B(5, 0.2)\n")
cat("============================\n")
cat("choose(5, 2)                 =", choose(5, 2), "\n")
cat("0.2^2 * 0.8^3                =", 0.2^2 * 0.8^3, "\n")
cat("choose(5, 2) * 0.2^2 * 0.8^3 =", choose(5, 2) * 0.2^2 * 0.8^3, "\n")
cat("dbinom(2, size = 5, prob = 0.2) =", dbinom(2, size = 5, prob = 0.2), "\n\n")

cat("Ganze Verteilung B(5, 0.2)\n")
print(data.frame(k = 0:5, P = dbinom(0:5, 5, 0.2)), row.names = FALSE)
cat("Summe =", sum(dbinom(0:5, 5, 0.2)), "\n")
