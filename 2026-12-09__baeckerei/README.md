# Praxistest PMM — Bäckerei (2026-12-09)

Bearbeitet: **Aufgaben 1–3** (Bäckerei in R, dieselbe Auswertung in Excel,
Zusammenhang von X², df und p-Wert).

**Dateien in diesem Ordner**

| Datei | Inhalt |
|---|---|
| `2026-12-09__baeckerei.Rproj` | RStudio-Projekt |
| `analyse.R` | Aufgabe 1: Einlesen, `is_ok`, Kreuztabelle, Chi-Quadrat-Test |
| `baeckerei.xlsx` | Aufgabe 2: ausgefüllte Excel-Vorlage mit Formeln |
| `daten/teiglinge.csv` | 400 Wägungen, 4 Backlinien, 8 fehlende Gewichte |
| `ergebnisse/kreuztabelle.csv` | Kreuztabelle aus R |
| `ergebnisse/chisq_test.txt` | Testergebnis aus R |

Sollgewicht 80 g, Toleranz ± 1,5 g → in Toleranz sind **78,5 g bis 81,5 g**
(Grenzen eingeschlossen).

---

## Aufgabe 1 — Teiglinge in R

### Einlesen

`daten/teiglinge.csv` ist mit **Semikolon** getrennt und verwendet das
**Dezimalkomma**. Deshalb wird die Datei mit `read.csv2()` eingelesen.
Die Kontrolle der ersten Zeilen zeigt die Gewichte richtig, z. B. `79,3` →
`79.3`, `80,4` → `80.4`. Die Spalte `gewicht_g` ist numerisch.

- 400 Zeilen, davon **8 ohne Gewicht** (`NA`)
- **392 Teiglinge** gehen in die Auswertung ein

### Spalte `is_ok`

```r
d$is_ok <- ifelse(
  is.na(d$gewicht_g), NA_character_,
  ifelse(d$gewicht_g >= 78.5 & d$gewicht_g <= 81.5,
         "in_Toleranz", "ausserhalb")
)
d$is_ok <- factor(d$is_ok, levels = c("ausserhalb", "in_Toleranz"))
```

Fehlende Gewichte bleiben `NA`, die acht gültigen Zellen liegen zwischen
78,5 g und 81,5 g.

### Kreuztabelle

| Linie | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| L1 | 6 | 92 | 98 |
| L2 | 8 | 89 | 97 |
| L3 | 6 | 93 | 99 |
| L4 | 19 | 79 | 98 |
| **Summe** | **39** | **353** | **392** |

### Chi-Quadrat-Test

```text
Pearson's Chi-squared test
X-squared = 13.331, df = 3, p-value = 0.003973
```

Der p-Wert ist kleiner als 0,05. Die Nullhypothese „Die vier Backlinien haben
denselben Anteil an Teiglingen außerhalb der Toleranz“ wird verworfen. Es gibt
also einen statistisch nachweisbaren Unterschied zwischen den Linien.

Den größten Beitrag liefert **L4**: Dort liegen 19 Teiglinge außerhalb der
Toleranz, erwartet wären 9,75. L1–L3 liegen dagegen etwas unter dem Erwartungswert.

---

## Aufgabe 2 — Dieselbe Auswertung in Excel

Die Datei `baeckerei.xlsx` ist vollständig ausgefüllt. Alle grauen Zellen
enthalten Werte bzw. Formeln mit Zellbezügen und den Grundrechenarten.

### Beobachtet und Summen (B5:D9)

| Linie | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| L1 | 6 | 92 | 98 |
| L2 | 8 | 89 | 97 |
| L3 | 6 | 93 | 99 |
| L4 | 19 | 79 | 98 |
| **Summe** | **39** | **353** | **392** |

Formeln: `=SUMME(B5:C5)`, `=SUMME(B5:B8)`, `=SUMME(C5:C8)`, `=SUMME(D5:D8)`.

### Erwartet (B13:C16)

Formel je Zelle: **Zeilensumme × Spaltensumme ÷ Gesamtzahl**, z. B.
`=$D5*B$9/$D$9`.

| Linie | erwartet ausserhalb | erwartet in_Toleranz |
|---|---:|---:|
| L1 | 9,7500 | 88,2500 |
| L2 | 9,6505 | 87,3495 |
| L3 | 9,8495 | 89,1505 |
| L4 | 9,7500 | 88,2500 |

### Abweichung (B20:C23)

Formel: **beobachtet − erwartet** (`=B5-B13`). Vorzeichen bleiben erhalten.

| Linie | Abweichung ausserhalb | Abweichung in_Toleranz |
|---|---:|---:|
| L1 | −3,7500 | +3,7500 |
| L2 | −1,6505 | +1,6505 |
| L3 | −3,8495 | +3,8495 |
| L4 | +9,2500 | −9,2500 |

### Zellbeitrag (B27:C30)

Formel: **Abweichung² ÷ erwartet** (`=B20^2/B13`).

| Linie | Beitrag ausserhalb | Beitrag in_Toleranz |
|---|---:|---:|
| L1 | 1,4423 | 0,1593 |
| L2 | 0,2823 | 0,0312 |
| L3 | 1,5045 | 0,1662 |
| L4 | 8,7756 | 0,9695 |

### X², df und p-Wert

| Zelle | Inhalt | Ergebnis |
|---|---|---:|
| B32 | `=SUMME(B27:C30)` | **13,331036** |
| B33 | `=(4-1)*(2-1)` | **3** |
| B34 | `=CHIVERT(B32;B33)` | **0,003973** |

Zusatz für Aufgabe 3:

| Zelle | Inhalt | Ergebnis |
|---|---|---:|
| B36 | `=CHIVERT(B32;1)` | 0,000261 |
| B37 | `=CHIVERT(B32;6)` | 0,038070 |

**Vergleich mit R:** X² = 13,331 und p = 0,003973 stimmen exakt mit der
R-Ausgabe überein; auch df = 3 ist gleich.

---

## Aufgabe 3 — X², df und p-Wert

### 3a — p-Wert bei gleichem X², aber anderem df

| Variante | df | p-Wert |
|---|---:|---:|
| Aufgabe 2 | 3 | 0,003973 |
| Versuch 1 | 1 | 0,000261 |
| Versuch 1 | 6 | 0,038070 |

X² bleibt mit 13,331 gleich. Der p-Wert ändert sich, weil er nicht nur von X²,
sondern auch von **df** abhängt: Der p-Wert ist die Fläche rechts von X² unter
der Chi-Quadrat-Verteilung mit dem jeweiligen df. Jedes df gehört zu einer
anderen Verteilung. Mit größerem df verschiebt sich die Verteilung nach rechts
(der Erwartungswert der Chi-Quadrat-Verteilung ist gleich df), daher ist
dasselbe X² dort weniger extrem und der p-Wert größer. Deshalb kann man einen
p-Wert nur zusammen mit dem df interpretieren.

### 3b — Verdoppelte Häufigkeiten (Versuch 2)

Werden alle acht beobachteten Häufigkeiten verdoppelt, ergibt sich:

```text
X-squared = 26.662, df = 3, p-value = 6.93e-06
```

X² ist mit 26,662 **genau doppelt so groß** wie vorher (2 · 13,331). Die
Backlinien liefern dadurch aber **keine unterschiedlicheren Ergebnisse**: Die
Anteile innerhalb der Linien sind unverändert. Beim Verdoppeln verdoppeln sich
beobachtete und erwartete Werte; jede Abweichung verdoppelt sich, im Zellbeitrag
steht im Zähler (2·Abweichung)² = 4·Abweichung² und im Nenner 2·erwartet, also
wird jeder Beitrag genau doppelt so groß. X² wächst somit allein wegen der
größeren Fallzahl, nicht wegen eines stärkeren Zusammenhangs.

### 3c — Zweite Bäckerei mit X² = 2,1 und df = 3

Der Grenzwert für df = 3 bei p = 0,05 ist **7,81**. Mit X² = 2,1 liegt der Wert
deutlich darunter, also ist **p > 0,05** (exakt p = 0,552). Die Nullhypothese
wird **nicht verworfen**: Es gibt keinen statistisch signifikanten Beleg dafür,
dass sich die vier Linien im Anteil außerhalb der Toleranz unterscheiden.

Das bedeutet aber **nicht**, dass die vier Linien gleich gut sind. Der Test
kann einen vorhandenen Unterschied nur nicht nachweisen; H₀ wird nicht
„bewiesen“, sondern nur beibehalten. Mit einer größeren Stichprobe könnte
derselbe Unterschied durchaus signifikant werden.

### 3d — Sind die Studierenden „4000-mal stärker“?

**Nein.** X² = 54.500 bei den Studierenden und X² ≈ 13 bei den Teiglingen
bedeuten nicht, dass der Zusammenhang dort 4000-mal stärker ist. X² wird aus
zwei Gründen größer, die nichts mit der Stärke des Zusammenhangs zu tun haben:

1. **Fallzahl:** Bei rund 362.000 Studierenden statt 392 Teiglingen werden
   schon kleine prozentuelle Abweichungen zu großen absoluten Abweichungen und
   damit zu einem großen X². Bei sehr großer n wird fast jeder noch so kleine
   Unterschied signifikant.
2. **Tabellengröße bzw. df:** Die Studierendentabelle ist mit 10 Zeilen ×
   6 Spalten (drei Abschlüsse × zwei Geschlechter, df = 45) deutlich größer als
   die Bäckerei-Tabelle (4 × 2, df = 3). Mehr Zellen bedeuten mehr Summanden im
   X² und einen anderen Vergleichsmaßstab.

Die Stärke des Zusammenhangs muss man mit standardisierten Werten beurteilen,
z. B. mit den Residuen, den Prozentanteilen oder mit **Cramérs V**. Ein großes
X² allein ist noch kein Beleg für einen starken Zusammenhang.

---

## Reproduzieren

1. `2026-12-09__baeckerei.Rproj` in RStudio öffnen.
2. `analyse.R` komplett ausführen (Source).
3. Die Datei `baeckerei.xlsx` in Excel öffnen; X² und p-Wert müssen mit der
   R-Ausgabe übereinstimmen.
