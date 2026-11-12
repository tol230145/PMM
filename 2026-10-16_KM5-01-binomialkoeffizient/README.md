# 2026-10-16 — KM5-01: n über k, Pascalsches Dreieck & Binomialverteilung

**Aufgabe:** Alle R-Aufgaben der Lektion
[KM5-01](https://georgernstgraf.github.io/GRG-PMM/unterricht/KM5-01-binomialkoeffizient-pascalsches-dreieck/lesson.html)
bzw. der zugehörigen `aufgabe.md` bearbeiten und im PMM-Repo abgeben.

**Abgabe:** R-Skript [`analyse.R`](analyse.R) + Antworten (diese Datei).

---

## 1. Vorhersagen (ohne R)

### 1a) Zeile 7 des Pascalschen Dreiecks

```text
1   7   21   35   35   21   7   1
```

Jede innere Zahl entsteht als Summe der beiden Zahlen direkt darüber
(Additionsregel). Die äußeren Zahlen sind immer 1, weil es genau einen
Weg gibt, 0 oder alle Elemente auszuwählen.

### 1b) `P(X = 2)` oder `P(X = 3)` bei `n = 5`, `p = 0,2`?

**Vorhersage:** `P(X = 2)` ist größer. Bei `p = 0,2` liegt der
Schwerpunkt der Verteilung links (bei `n·p = 1`); größere `k` werden
schnell unwahrscheinlicher.

**Kontrolle:** `P(X = 2) = 0,2048`, `P(X = 3) = 0,0512` — die
Vorhersage stimmt.

---

## 2. Das Dreieck in R prüfen

### 2a) `choose(7, 0:7)`

```r
choose(7, 0:7)
# 1 7 21 35 35 21 7 1
```

Die Ausgabe stimmt mit Zeile 7 überein. Es gibt keine Abweichung.

### 2b) Additionsregel

```r
choose(6, 2) + choose(6, 3)  # 15 + 20 = 35
choose(7, 3)                 # 35
```

Formel:

\[
\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}
\]

### 2c) Symmetrie

```r
choose(9, 4)  # 126
choose(9, 5)  # 126
```

„4 aus 9 auswählen“ ist dasselbe wie „5 aus 9 weglassen“: Jede Auswahl
von 4 Elementen legt eindeutig die 5 nicht gewählten Elemente fest.
Deshalb gilt allgemein \(\binom{n}{k} = \binom{n}{n-k}\).

---

## 3. Von den Wegen zur Verteilung

### 3a) `P(X = 2)` bei `n = 5`, `p = 0,2`

```r
choose(5, 2) * 0.2^2 * 0.8^3  # 0,2048
dbinom(2, 5, 0.2)             # 0,2048
```

- `choose(5, 2) * 0.2^2 * 0.8^3` entspricht **„Wege zählen × Weg
  gewichten“**: 10 mögliche Anordnungen, jede mit der Wahrscheinlichkeit
  `0,2² · 0,8³`.
- `dbinom(2, 5, 0.2)` fasst beides in einer Funktion zusammen.

### 3b) Ganze Verteilung und Summe

| k | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| P(X = k) | 0,32768 | 0,40960 | 0,20480 | 0,05120 | 0,00640 | 0,00032 |

```r
sum(dbinom(0:5, 5, 0.2))  # 1
```

Die Summe muss 1 sein, weil die Ereignisse „genau 0, 1, 2, 3, 4 oder 5
defekte Teile“ **alle möglichen Wege** abdecken und sich nicht
überschneiden. Die Wahrscheinlichkeiten aller möglichen Ausgänge
zusammen ergeben immer 100 %.

### 3c) `pbinom(2, 5, 0.2)`

```r
pbinom(2, 5, 0.2)  # 0,94208
```

Das bedeutet: Die Wahrscheinlichkeit, dass bei 5 geprüften Teilen
**höchstens 2 defekt** sind, beträgt **94,208 %**. Nur mit etwa
5,792 % sind 3 oder mehr Teile defekt.

---

## 4. Transfer: eigene Maschine (`p = 0,05`, `n = 20`)

### 4a) Wahrscheinlichkeiten für 0 bis 3 defekte Teile

```r
dbinom(0:3, 20, 0.05)
# 0,35848592 0,37735360 0,18867680 0,05958215
```

| k | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| P(X = k) | 0,3585 | 0,3774 | 0,1887 | 0,0596 |

### 4b) Verteilung und höchster Balken

![Binomialverteilung B(20, 0.05)](verteilung.png)

Der höchste Balken liegt bei **k = 1**. Der Erwartungswert ist
`n·p = 20 · 0,05 = 1`; der Modus der Binomialverteilung liegt bei
`floor((n+1)·p) = floor(1,05) = 1`. `k = 0` ist ebenfalls sehr
wahrscheinlich (35,8 %), aber etwas weniger als `k = 1` (37,7 %).

### 4c) `dbinom(2, 5, 0,05)` vs. `dbinom(2, 10, 0,05)`

```r
dbinom(2, 5, 0.05)   # 0,0214
dbinom(2, 10, 0.05)  # 0,0746
```

Mehr geprüfte Teile bedeuten **mehr Gelegenheiten**, genau 2 defekte
Teile zu finden. Die Ausschussquote bleibt gleich, aber die Verteilung
verschiebt sich nach rechts und wird breiter; deshalb steigt die
Wahrscheinlichkeit für genau 2 Defekte von etwa 2,1 % auf etwa 7,5 %.

### 4d) Warum ist `(0 über 0) = 1`?

Es gibt genau **eine** Möglichkeit, aus 0 Versuchen 0 Erfolge
auszuwählen: die leere Sequenz. Deshalb ist `choose(0, 0) = 1`.

---

## 5. Kapitel-Check (Navarro Kap. 9)

### 5a) Drei Bedingungen der Binomialverteilung

1. **Feste Anzahl von Versuchen `n`** — hier: `n = 20` Teile. ✅
2. **Genau zwei mögliche Ausgänge pro Versuch** (defekt / nicht defekt)
   mit **konstanter Erfolgswahrscheinlichkeit `p`** — hier:
   `p = 0,05`. ✅ (sofern der Prozess stabil bleibt)
3. **Unabhängigkeit der Versuche** — hier: nur erfüllt, wenn die 20
   Teile zufällig und unabhängig geprüft werden. ✅ unter dieser Annahme.

### 5b) Was liefern `choose()`, `dbinom()` und `pbinom()`?

| Funktion | gibt zurück … |
|---|---|
| `choose(n, k)` | die **Anzahl der Wege**, `k` aus `n` auszuwählen (ohne Reihenfolge) |
| `dbinom(k, n, p)` | die **Punktwahrscheinlichkeit** `P(X = k)` |
| `pbinom(k, n, p)` | die **kumulierte Wahrscheinlichkeit** `P(X ≤ k)` |

**Antwort an die Kundin:** „Wie wahrscheinlich sind höchstens 2 defekte
Teile in der Stichprobe?“ →

```r
pbinom(2, 20, 0.05)  # 0,9245
```

Die Wahrscheinlichkeit beträgt **92,45 %**.

---

## 6. R-Code

Vollständig in [`analyse.R`](analyse.R). Ausführen im Repo-Root:

```sh
Rscript 2026-10-16_KM5-01-binomialkoeffizient/analyse.R
```
