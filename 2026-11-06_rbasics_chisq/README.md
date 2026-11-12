# 2026-11-06 — R-Basics & Chi-Quadrat-Test

**Aufgabe:** Chi-Quadrat-Test an den Betriebsdaten (Unabhängigkeitstest,
Anpassungstest, Voraussetzungen) sowie die Beispiele 2 und 3 aus
`unterricht/KM7-02-chi-quadrat-test/aufgabe.md`.

**Abgabe:** R-Skript [`main.R`](main.R) bzw. [`data/main.R`](data/main.R)
+ Ergebnisse in [`ergebnisse/`](ergebnisse/) + Antworten (diese Datei).

**Daten:** `data/betriebsdaten.csv` — 120 Zeilen, 4 fehlende Messungen
(`NA`), also **116 gültige Messungen**. Sollmaß 10,00 mm, Toleranz
± 0,15 mm.

---

## 1. Chi-Quadrat-Test an den Betriebsdaten

### 1a) Kreuztabelle

```r
daten$iok <- ifelse(is.na(daten$masse_mm), NA,
             ifelse(round(abs(daten$masse_mm - 10), 10) > 0.15,
                    "ausserhalb", "in_Toleranz"))
tab <- table(daten$maschine, daten$iok)
tab
```

```text
     ausserhalb in_Toleranz
M1            0          37
M2            0          39
M3            4          36
```

**Wie viele gültige Messungen?** `0 + 37 + 0 + 39 + 4 + 36 = 116`.
Nicht 120, weil bei **4 Teilen** die Messung fehlt (`masse_mm = NA`);
diese Fälle werden in der Tabelle nicht mitgezählt.

### 1b) Erwartete Häufigkeit bei Unabhängigkeit

Formel:

\[
\text{erwartet}_{ij} = \frac{\text{Zeilensumme}_i \cdot
\text{Spaltensumme}_j}{\text{Gesamtsumme}}
\]

Für M1 und „außerhalb“:

\[
\frac{37 \cdot 4}{116} = \frac{148}{116} = 1{,}2759
\]

**Erwartet M1 außerhalb:** **1,2759** Teile.

### 1c) Teststatistik von Hand

```r
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
round((tab - erwartet)^2 / erwartet, 4)
```

| Zelle | beobachtet | erwartet | Beitrag |
|---|---:|---:|---:|
| M1 außerhalb | 0 | 1,2759 | 1,2759 |
| M2 außerhalb | 0 | 1,3448 | 1,3448 |
| M3 außerhalb | 4 | 1,3793 | 4,9793 |

**Summe der Beiträge in der Spalte „außerhalb“:** `1,2759 + 1,3448 +
4,9793 = 7,6000`.

**`chisq.test(tab)$statistic`:** **7,8714**. Die Differenz kommt von den
drei Zellen „in_Toleranz“ (Beiträge 0,0456 + 0,0480 + 0,1778 = 0,2714);
denn die Chi-Quadrat-Statistik summiert **alle sechs Zellen**.

**Größter Beitrag:** M3 außerhalb (4,9793). Das ist gleichzeitig die
Zelle mit der größten relativen Abweichung (4 statt 1,3793) **und** dem
kleinsten erwarteten Nenner (1,3793). Beides verstärkt den Beitrag.

### 1d) Unabhängigkeitstest

```r
chisq.test(tab)
fisher.test(tab)
```

| Größe | Wert |
|---|---|
| X² | 7,8714 |
| df | 2 |
| p-Wert (Chi) | 0,01953 |
| p-Wert (Fisher) | 0,03347 |

**df-Formel:** `df = (Zeilen − 1) · (Spalten − 1) = (3 − 1) · (2 − 1) = 2`.

**Warum weichen Chi und Fisher leicht ab?** Der Chi-Quadrat-Test
verwendet die **Näherung** an die Chi-Quadrat-Verteilung; Fisher
berechnet die exakte Wahrscheinlichkeit der Tabelle (hypergeometrisch).
Bei kleinen erwarteten Häufigkeiten ist die Näherung ungenau, deshalb
unterscheiden sich die p-Werte.

**Warnung von R (wörtlich):**

```text
Chi-Quadrat-Approximation kann inkorrekt sein
```

(englisch: *Chi-squared approximation may be incorrect*)

**Satz mit 0,0195:** „Wenn Maschine und Toleranz **unabhängig**
wären, wäre eine mindestens so große Abweichung wie X² = 7,8714 nur mit
einer Wahrscheinlichkeit von **0,0195** (1,95 %) zu erwarten.“

**Folgerung:** `p = 0,0195 < 0,05` → **H0 wird verworfen**. Es gibt
einen statistisch nachweisbaren Zusammenhang zwischen Maschine und
Toleranzstatus.

### 1e) Anpassungstest gegen 10 % Ausschuss

```r
chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1))
```

| Maschine | beobachtet (in / aus) | erwartet (in / aus) | X² | df | p-Wert |
|---|---|---|---:|---:|---:|
| M1 | 37 / 0 | 37 / 3,7 | 4,1111 | 1 | 0,0426 |
| M2 | 39 / 0 | 39 / 3,9 | 4,3333 | 1 | 0,0374 |
| M3 | 36 / 4 | 36 / 4,0 | 0 | 1 | 1,0000 |

**Welche Maschine fällt auf?** M1 und M2 haben `p < 0,05`; M3 hat
`p = 1`. M1 und M2 weichen also statistisch von der Sollquote 10 % ab.

**In welche Richtung?** Beide haben **0 Ausschussteile** beobachtet,
erwartet wären 3,7 bzw. 3,9. Sie liegen damit **unter** der Sollquote,
die Abweichung geht also in die **gute Richtung** (weniger Ausschuss
als vorgegeben). M3 liegt mit 4 von 40 genau auf der Sollquote
(10 %); deshalb ist `p = 1`.

**Wie erkennt man die Richtung, wenn der Test nur einen p-Wert
liefert?** Der p-Wert sagt nur, **ob** eine Abweichung vorliegt, nicht
**wohin**. Die Richtung sieht man erst im Vergleich von beobachtet und
erwartet: `0 < 3,7` (M1), `0 < 3,9` (M2), `4 = 4,0` (M3).

**Warum ist der Anpassungstest kein Güteurteil über den Prozess?** Er
prüft nur, ob die beobachteten Häufigkeiten mit einer **vorgegebenen
Sollverteilung** vereinbar sind. Er sagt nichts über Prozessstabilität,
Prozessfähigkeit, Ursachen, Messsystem oder wirtschaftliche Relevanz.
Ein signifikanter Test kann auch eine **Verbesserung** anzeigen — wie
bei M1 und M2.

### 1f) Voraussetzungen prüfen

**Welche der sechs erwarteten Häufigkeiten liegen unter 5?**

| Zelle | erwartet | < 5? |
|---|---:|---|
| M1 außerhalb | 1,2759 | ja |
| M2 außerhalb | 1,3448 | ja |
| M3 außerhalb | 1,3793 | ja |
| M1 in Toleranz | 35,7241 | nein |
| M2 in Toleranz | 37,6552 | nein |
| M3 in Toleranz | 38,6207 | nein |

Das sind **3 von 6 Zellen = 50 %**. Die 80-%-Regel verlangt, dass
mindestens 80 % der erwarteten Häufigkeiten ≥ 5 sind. Sie ist hier
**nicht erfüllt**.

**Was bedeutet das für `p = 0,0195`?** Der Chi-Quadrat-p-Wert ist nur
eine **Näherung** und bei so kleinen Erwartungswerten nicht verlässlich.
Die passende Alternative ist der **Fisher-Exakt-Test**; er liefert
`p = 0,03347`. Weil auch dieser Wert `< 0,05` ist, bleibt die
Entscheidung „H0 verwerfen“ bestehen — aber die genaue Zahl kommt aus
Fisher, nicht aus der Chi-Quadrat-Näherung.

**Warnung beim Anpassungstest:** R warnt auch dort mit

```text
Chi-Quadrat-Approximation kann inkorrekt sein
```

weil die erwarteten Ausschuss-Häufigkeiten 3,7 / 3,9 / 4,0 alle **unter
5** liegen. Alle p-Werte aus 1e sind daher Näherungen. Exakte
Binomialtests liefern:

| Maschine | beobachtet | exakter p-Wert |
|---|---:|---:|
| M1 | 0 / 37 | 0,0477 |
| M2 | 0 / 39 | 0,0296 |
| M3 | 4 / 40 | 1,0000 |

Das bestätigt: M1 und M2 weichen signifikant ab (weniger Ausschuss),
M3 nicht.

### 1g) Kapitel-Check (Navarro Kap. 12)

**Drei Voraussetzungen des Chi-Quadrat-Tests:**

1. **Unabhängige Beobachtungen** (Zufallsstichprobe; jede Beobachtung
   gehört zu genau einer Zelle).
2. **Kategoriale Merkmale bzw. Häufigkeiten** (keine metrischen
   Messwerte als Zellenwerte).
3. **Ausreichend große erwartete Häufigkeiten** (Faustregel: mindestens
   80 % der Zellen ≥ 5, keine Zelle < 1).

**Prüfung im Datensatz:** Die Merkmale „Maschine“ und „Toleranz“ sind
kategorial ✅. Die erwarteten Häufigkeiten sind **nicht** ausreichend
groß ❌ (3 von 6 Zellen < 5). Die Unabhängigkeit ist fraglich ⚠️, weil
je Charge vier Teile geprüft werden und diese Teile gemeinsame
Charge-Effekte haben können.

**Unterschied Unabhängigkeitstest vs. Anpassungstest:**

- **Unabhängigkeitstest:** „Hängen zwei kategoriale Merkmale zusammen?“
  Eingabe: eine **Kreuztabelle** → `chisq.test(tab)`.
- **Anpassungstest:** „Folgt ein Merkmal einer **vorgegebenen
  Verteilung**?“ Eingabe: ein **Vektor** + `p = ...` →
  `chisq.test(beobachtet, p = c(0.9, 0.1))`.

**Hat der Kollege recht?** Nein. `p = 0,0195` stammt aus dem
**Unabhängigkeitstest** (Maschine × Toleranz) und sagt nur, dass ein
Zusammenhang existiert. Er sagt nicht, welche Maschine „schlecht“ ist.
Der Anpassungstest für M3 ergibt sogar `p = 1`, weil M3 mit 4 von 40
genau der 10-%-Sollquote entspricht. Für ein Qualitätsurteil braucht man
Richtung, Prozessfähigkeit, Stabilität und praktische Relevanz — nicht
nur einen p-Wert.

### 1h) Ergebnis sichern

```r
urxn <- as.data.frame.matrix(tab)
urxn <- cbind(maschine = rownames(urxn), urxn)
dir.create("ergebnisse", showWarnings = FALSE)
write.csv(urxn, "ergebnisse/kreuztabelle.csv", row.names = FALSE)
```

Die Datei [`ergebnisse/kreuztabelle.csv`](ergebnisse/kreuztabelle.csv)
enthält `maschine` als erste Spalte und die sechs Zahlen.

**Warum scheitert `write_csv(tab, "tab.csv")`?** `tab` ist ein
`table`-Objekt, kein Data Frame. `readr::write_csv()` erwartet einen
Data Frame.

**Warum verliert `write.csv(tab, "tab.csv", row.names = FALSE)` die
Maschinen ohne Fehlermeldung?** Die Maschinenbezeichnungen sind
**Zeilennamen** der Tabelle. Mit `row.names = FALSE` werden sie
weggelassen — die Zahlen bleiben, die Zuordnung zur Maschine geht
verloren.

**Zurücklesen und erneut testen:**

```r
zurueck <- read.csv("ergebnisse/kreuztabelle.csv")
rownames(zurueck) <- zurueck$maschine
zurueck$maschine <- NULL
chisq.test(as.matrix(zurueck))
# X-squared = 7.8714, df = 2, p-value = 0.01953
```

**Zusatz:** `broom::tidy(res)` schreibt das Testergebnis als einzeilige
CSV; die erwarteten Häufigkeiten kommen als
[`ergebnisse/erwartet.csv`](ergebnisse/erwartet.csv). Vergisst man
`row.names = FALSE`, landen die Zeilennamen als zusätzliche erste
Spalte in der Datei (oder die Maschinenbezeichnung geht verloren).

---

## 2. Beispiel 2 — Selbsttest im WÜ-Format

| Frage | Lösungsmenge | Kurzbegründung |
|---|---|---|
| 2.1 | **1** | Der Test arbeitet auf Häufigkeiten in Kategorien; `masse_mm` wäre metrisch. |
| 2.2 | **1** | Erwartet = Zeilensumme · Spaltensumme / Gesamtsumme. |
| 2.3 | **1** | `df = (3 − 1) · (2 − 1) = 2`. |
| 2.4 | **1, 2** | Rund 2 % ist die Wahrscheinlichkeit unter H0; daraus folgt Verwerfen. |
| 2.5 | **1, 2** | 0 statt 3,7 ist eine Abweichung; die Richtung (besser) sagt der Test nicht. |
| 2.6 | **1, 2** | Bei kleinen Erwartungswerten ist Fisher exakt; `correct = FALSE` behebt das Problem nicht. |
| 2.7 | **1, 2** | Unabhängigkeitstest und Anpassungstest beantworten verschiedene Fragen. |
| 2.8 | **keine** | Keine der vier Aussagen ist richtig. |

---

## 3. Beispiel 3 — Wareneingang und Schichtbetrieb

### 3a) Anpassungstest gegen 50 % / 30 % / 20 %

Beobachtet: A = 96, B = 68, C = 36; gesamt 200.
Erwartet: A = 100, B = 60, C = 40.

```r
beobachtet <- c(A = 96, B = 68, C = 36)
chisq.test(beobachtet, p = c(0.5, 0.3, 0.2))
```

**X² = 1,6267, df = 2, p = 0,4434.**

**Ergebnis in einem Satz:** Die Lieferung passt zur Sollverteilung
50/30/20; die Abweichung ist mit `p = 0,4434` nicht signifikant.

**80-%-Regel:** Die erwarteten Häufigkeiten sind 100, 60 und 40 — alle
≥ 5, die Regel ist erfüllt.

### 3b) Unabhängigkeitstest „Nachbearbeitung × Lieferant“

| Lieferant | nachbearbeitet | ohne Nacharbeit |
|---|---:|---:|
| A | 14 | 82 |
| B | 18 | 50 |
| C | 9 | 27 |

```r
m <- matrix(c(14, 82, 18, 50, 9, 27), nrow = 3, byrow = TRUE)
chisq.test(m)
```

**X² = 3,9968, df = 2, p = 0,1356.**

Erwartete Häufigkeiten:

| Lieferant | nachbearbeitet | ohne Nacharbeit |
|---|---:|---:|
| A | 19,68 | 76,32 |
| B | 13,94 | 54,06 |
| C | 7,38 | 28,62 |

Alle erwarteten Häufigkeiten sind ≥ 5 (Minimum 7,38); die
Voraussetzung ist erfüllt. Der Test ist **nicht signifikant**: Es gibt
keinen statistisch nachweisbaren Zusammenhang zwischen Lieferant und
Nachbearbeitung.

**Wenn die Voraussetzung verletzt wäre:** Bei einer 2×2-Tabelle
`fisher.test()` verwenden; bei größeren Tabellen Kategorien
zusammenfassen oder die p-Werte per Monte-Carlo-Simulation schätzen
(`simulate.p.value = TRUE`).

### 3c) Stellungnahme „Lieferant C ist der schlechteste“

Der Test sagt **nicht**, dass C der schlechteste Lieferant ist. Er sagt
nur, dass die beobachteten Nachbearbeitungszahlen mit der Annahme
„kein Zusammenhang“ vereinbar sind (`p = 0,1356`). Selbst bei einem
signifikanten Ergebnis wäre damit nur ein **Zusammenhang** gezeigt, keine
Rangordnung und keine Ursache. Für ein Lieferantenurteil bräuchte man
die Nachbearbeitungsquoten mit Konfidenzintervallen, mehrere
Lieferungen über die Zeit, die Stückzahlen als Basis und eine
praktische Bewertung der Kosten — nicht nur einen p-Wert.

---

## 4. Ausführen

RStudio-Projekt `2026-11-06_rbasics_chisq.Rproj` öffnen und
[`main.R`](main.R) ausführen (oder im Projektordner
`Rscript main.R`). Die Ergebnisse landen in
[`ergebnisse/`](ergebnisse/):

- `kreuztabelle.csv`
- `erwartet.csv`
- `chisq.csv`
