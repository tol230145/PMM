# 2026-11-08 — Read/Write: Excel einlesen, CSV schreiben

**Aufgabe (aus dem 4AHWIT-y-README, 2026-11-06):**

1. Im Repo-Root ein neues R-Projekt anlegen (z. B. `2026-11-08_chisq`).
2. `read_excel` oder ähnlich recherchieren, eine Excel-Datei erzeugen
   bzw. kopieren, in `data/` speichern und in eine R-Datenstruktur laden.
3. Die Daten mit `write_csv` als CSV in den Ordner `output/` schreiben.

**Abgabe:** dieses Projekt mit Skript, Excel-Eingabe und CSV-Ausgabe.

---

## 1. Projektstruktur

```text
2026-11-08_chisq/
├── 2026-11-08_chisq.Rproj
├── README.md
├── data/
│   └── betriebsdaten.xlsx
├── scripts/
│   ├── erzeuge_excel.R      # optional: xlsx aus CSV erzeugen
│   └── analyse.R            # read_excel -> output/*.csv
└── output/
    ├── betriebsdaten.csv
    └── kennzahlen.csv
```

## 2. Was ist `read_excel`?

`readxl::read_excel()` liest **Excel-Dateien** (`.xlsx`, `.xls`) ein.
Im Gegensatz zu `read.csv()` / `readr::read_csv()`, die Textdateien
lesen, versteht `read_excel()` das Excel-Format mit Tabellenblättern,
Datumszellen und Zelltypen.

```r
library(readxl)
daten <- read_excel("data/betriebsdaten.xlsx")
```

`read_excel()` liefert ein **Tibble** (Data Frame) zurück. Die
Betriebsdaten haben 120 Zeilen und 3 Spalten:

```text
# A tibble: 120 × 3
  maschine charge masse_mm
  <chr>     <dbl>    <dbl>
1 M1          101    10
2 M1          101    10.02
...
```

Die Excel-Datei wurde aus den bereits vorhandenen Betriebsdaten
erzeugt (siehe [`scripts/erzeuge_excel.R`](scripts/erzeuge_excel.R)):

```r
library(writexl)
daten <- read.csv("../2026-11-06_rbasics_chisq/data/betriebsdaten.csv")
write_xlsx(daten, "data/betriebsdaten.xlsx")
```

## 3. CSV schreiben

```r
dir.create("output", showWarnings = FALSE)
readr::write_csv(daten, "output/betriebsdaten.csv")
```

`write_csv()` schreibt den Data Frame als CSV **ohne** Zeilennamen und
**ohne** zusätzliche Indexspalte — genau das, was man zum Weitergeben
will. Zusätzlich wird eine kleine Kennzahlen-Tabelle geschrieben:

```r
readr::write_csv(kennzahlen, "output/kennzahlen.csv")
```

> **Hinweis zur Ausführung:** Das Skript versucht zuerst
> `readr::write_csv()`. Falls `readr` (bzw. die Abhängigkeit `bit64`)
> auf einem Rechner nicht geladen werden kann, fällt es automatisch auf
> `write.csv(..., row.names = FALSE)` zurück. Das Ergebnis ist dieselbe
> CSV-Datei.

## 4. Ergebnis

**`output/betriebsdaten.csv`** — alle 120 Messungen:

```csv
maschine,charge,masse_mm
M1,101,10
M1,101,10.02
M1,101,9.92
...
```

**`output/kennzahlen.csv`** — Kennzahlen je Maschine:

| maschine | n | mittel | s |
|---|---:|---:|---:|
| M1 | 37 | 10,000541 | 0,031530 |
| M2 | 39 | 9,976923 | 0,040010 |
| M3 | 40 | 10,062750 | 0,069614 |

Die fehlenden Messungen bleiben als `NA` in der CSV erhalten
(`readr::write_csv()` schreibt eine leere Zelle, der Base-R-Fallback
schreibt `NA`); `n` zählt nur die gültigen Werte.

## 5. Ausführen

RStudio-Projekt `2026-11-08_chisq.Rproj` öffnen und
[`scripts/analyse.R`](scripts/analyse.R) ausführen:

```r
source("scripts/analyse.R")
```

Oder im Projektordner:

```sh
Rscript scripts/analyse.R
```

Die Excel-Datei neu erzeugen (optional, benötigt `writexl`):

```r
source("scripts/erzeuge_excel.R")
```
