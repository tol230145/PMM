# 2026-10-02 — n über k, Binomialverteilung & R-Einstieg

**Aufgabe bis zum nächsten Mal:** `sd(x)`/`var(x)` an einer eigenen
Zahlenliste ausprobieren, die `n−1`-Korrektur erklären, das Setup
fertigstellen und `dbinom(2, size = 5, prob = 0.2)` mit der
Handrechnung vergleichen.

**Abgabe:** R-Skript [`analyse.R`](analyse.R) + Antworten (diese Datei).

---

## 1. Standardabweichung vs. Varianz

Eigene Zahlenliste:

```r
x <- c(12.3, 12.5, 11.9, 12.8, 12.1, 12.4, 12.0)
mean(x)   # 12,2857
median(x) # 12,3
sd(x)     # 0,3132
var(x)    # 0,0981
```

`var(x)` ist die **mittlere quadratische Abweichung** vom Mittelwert und
hat die Einheit `mm²`. `sd(x)` ist die Wurzel daraus und hat wieder die
Einheit `mm` — deshalb ist `sd()` für die Interpretation meist die
anschaulichere Zahl. Inhaltlich messen beide dieselbe Streuung:
`sd(x) = sqrt(var(x)) = 0,3132`.

## 2. Warum durch `n−1` statt durch `n`?

Bei einer **Stichprobe** kennt man den wahren Mittelwert `μ` der
Grundgesamtheit nicht und verwendet das Stichprobenmittel `x̄`. Die
Abweichungen werden also vom eigenen `x̄` aus gemessen. Dadurch fallen
die Abweichungsquadrate im Schnitt etwas kleiner aus als beim wahren
`μ`; teilt man durch `n`, wird die Varianz systematisch **unterschätzt**.
Die Division durch `n−1` (Bessel-Korrektur) macht die Schätzung
**erwartungstreu**. Anschaulich: Ein Freiheitsgrad geht für die Schätzung
des Mittelwerts verloren.

```r
n <- length(x)
var(x) * (n - 1) / n   # 0,0841  (Division durch n)
var(x)                 # 0,0981  (Division durch n-1)
```

## 3. Setup

R, RStudio, Git, VS Code und die Pakete `tidyverse` sowie
`palmerpenguins` sind installiert; `glimpse(penguins)` liefert
344 Zeilen und 8 Spalten. Das Repo ist geklont und mit RStudio
verbunden.

## 4. `dbinom` und `choose` nachrechnen

Für `n = 5`, `p = 0,2` und `k = 2`:

```text
P(X = 2) = (5 über 2) · 0,2² · 0,8³
         = 10 · 0,04 · 0,512
         = 0,2048
```

```r
choose(5, 2)                    # 10
0.2^2 * 0.8^3                   # 0,02048
choose(5, 2) * 0.2^2 * 0.8^3    # 0,2048
dbinom(2, size = 5, prob = 0.2) # 0,2048
```

Beide Rechenwege liefern **0,2048** (≈ 20,5 %). `choose()` zählt nur die
Wege, `dbinom()` multipliziert die Wege gleich mit der
Wahrscheinlichkeit eines einzelnen Weges.

## 5. R-Code

Vollständig in [`analyse.R`](analyse.R). Ausführen im Repo-Root:

```sh
Rscript 2026-10-02-binomialkoeffizient-pascalsches-dreieck/analyse.R
```
