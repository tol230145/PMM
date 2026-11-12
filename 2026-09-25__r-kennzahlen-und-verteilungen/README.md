# 2026-09-25 — R rechnet: Kennzahlen & Verteilungen

**Aufgabe:** Betriebsdaten je Maschine auswerten (`mean`, `median`, `sd`,
`IQR`), die Ausschuss-Wahrscheinlichkeit unter Normalannahme mit `pnorm`
berechnen und die Normalannahme mit einem Histogramm beurteilen.

**Abgabe:** R-Skript [`analyse.R`](analyse.R) + kurze Antwort (diese Datei).

---

## 1. Vorhersage

**Tipp vor der Rechnung:** M3 hat die größte Streuung. Der Blick auf die
Messwerte zeigt bei M3 die größte Spannweite; M1 wirkt am engsten.

## 2. Kennzahlen je Maschine

Datensatz: `2026-11-06_rbasics_chisq/data/betriebsdaten.csv`
(120 Zeilen, davon 4 mit fehlendem `masse_mm` → 116 gültige Messungen).

| Maschine | n | Mittelwert (mm) | Median (mm) | s (mm) | IQR (mm) |
|---|---:|---:|---:|---:|---:|
| M1 | 37 | 10,0005 | 10,00 | 0,0315 | 0,04 |
| M2 | 39 | 9,9769 | 9,98 | 0,0400 | 0,05 |
| M3 | 40 | 10,0628 | 10,06 | 0,0696 | 0,09 |

**Vergleich mit dem Tipp:** M3 hat tatsächlich die größte Streuung
(`s = 0,0696 mm`, `IQR = 0,09 mm`). M1 ist am genauesten
(`s = 0,0315 mm`), M2 liegt dazwischen.

## 3. Ausschuss-Wahrscheinlichkeit unter Normalannahme

Für jede Maschine wird angenommen:
`X ~ N(mean, sd)` mit dem geschätzten Mittelwert und der geschätzten
Standardabweichung. Die Toleranz ist `10,00 ± 0,15 mm`, also
`[9,85; 10,15]`.

```r
1 - (pnorm(10.15, mean(x), sd(x)) - pnorm(9.85, mean(x), sd(x)))
```

| Maschine | P(außerhalb der Toleranz) |
|---|---:|
| M1 | 0,0002 % |
| M2 | 0,0764 % |
| M3 | 10,6162 % |

**Deutung:** Unter der Normalannahme wäre bei M1 und M2 praktisch kein
Ausschuss zu erwarten. Bei M3 wären rund **10,6 %** der Teile außerhalb
der Toleranz — das ist der kritische Prozess.

## 4. Histogramm und Normalannahme

![Histogramme der drei Maschinen](histogramm.png)

- **M1:** sehr eng um 10,00 mm, aber mit einem einzelnen tiefen Wert bei
  ca. 9,92 mm. Die Verteilung ist dadurch nicht perfekt glockenförmig.
- **M2:** annähernd glockenförmig, Schwerpunkt etwas unter 10,00 mm.
- **M3:** deutlich breiter, flacher und weniger symmetrisch; der
  Schwerpunkt liegt über 10,00 mm, zusätzlich gibt es einen hohen Wert
  bei 10,20 mm.

**Fazit:** Für M1 und M2 ist die Normalannahme als grobe Näherung
brauchbar, für M3 nur eingeschränkt. Bei M3 ist die Streuung so groß,
dass die Normalverteilung die Realität nicht gut beschreibt — und genau
deshalb ist die berechnete Ausschuss-Wahrscheinlichkeit von 10,6 % auch
nur eine Modellschätzung, keine Messung.

## 5. R-Code

Das vollständige Skript liegt in [`analyse.R`](analyse.R). Ausführen im
Repo-Root:

```sh
Rscript 2026-09-25__r-kennzahlen-und-verteilungen/analyse.R
```
