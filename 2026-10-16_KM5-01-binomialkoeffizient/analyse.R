# 2026-10-16 — KM5-01: n ueber k und Binomialverteilung
#
# Alle R-Aufgaben der Lektion KM5-01.
# Ausfuehren im Repo-Root:
#   Rscript 2026-10-16_KM5-01-binomialkoeffizient/analyse.R

cat("1. Pascalsches Dreieck: Zeile 7\n")
cat("==============================\n")
print(choose(7, 0:7))

cat("\n2. Additionsregel und Symmetrie\n")
cat("===============================\n")
cat("choose(6, 2) + choose(6, 3) =", choose(6, 2) + choose(6, 3), "\n")
cat("choose(7, 3)                =", choose(7, 3), "\n")
cat("choose(9, 4)                =", choose(9, 4), "\n")
cat("choose(9, 5)                =", choose(9, 5), "\n")

cat("\n3. Von den Wegen zur Verteilung (n = 5, p = 0.2)\n")
cat("=================================================\n")
cat("choose(5, 2) * 0.2^2 * 0.8^3 =", choose(5, 2) * 0.2^2 * 0.8^3, "\n")
cat("dbinom(2, 5, 0.2)            =", dbinom(2, 5, 0.2), "\n")

verteilung <- data.frame(k = 0:5, P = dbinom(0:5, 5, 0.2))
print(verteilung, row.names = FALSE)
cat("Summe =", sum(verteilung$P), "\n")
cat("pbinom(2, 5, 0.2) =", pbinom(2, 5, 0.2), "\n")

cat("\n4. Transfer: Maschine mit 5 % Ausschuss, n = 20\n")
cat("================================================\n")
p0bis3 <- dbinom(0:3, 20, 0.05)
names(p0bis3) <- 0:3
print(p0bis3)
cat("Groesstes k:", which.max(dbinom(0:20, 20, 0.05)) - 1, "\n")
cat("dbinom(2, 5, 0.05)  =", dbinom(2, 5, 0.05), "\n")
cat("dbinom(2, 10, 0.05) =", dbinom(2, 10, 0.05), "\n")
cat("choose(0, 0)        =", choose(0, 0), "\n")

png("2026-10-16_KM5-01-binomialkoeffizient/verteilung.png",
    width = 1200, height = 600, res = 120)
barplot(dbinom(0:20, 20, 0.05),
        names.arg = 0:20,
        main = "Binomialverteilung B(20, 0.05)",
        xlab = "k (defekte Teile)",
        ylab = "P(X = k)",
        col = "lightgreen")
dev.off()
cat("\nPlot gespeichert: 2026-10-16_KM5-01-binomialkoeffizient/verteilung.png\n")

cat("\n5. Kundinnenfrage: hoechstens 2 defekte Teile\n")
cat("=============================================\n")
cat("pbinom(2, 20, 0.05) =", pbinom(2, 20, 0.05), "\n")
