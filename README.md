# PMM — Diego Tole

Persönliches Repo für das Fach **PMM (Prozessmanagement)** an der
HTL Spengergasse, Kohorte **4AHWIT-y**.

Hier liegen alle Aufgaben, Hausübungen und R-Projekte aus dem
Wintersemester 2026/27 — jeweils mit R-Skript, Ergebnissen und einer
kurzen schriftlichen Antwort.

**Letzter Stand:** 2026-12-09

---

## Aufgaben & Hausübungen

| Datum | Thema | Abgabe | Status |
|---|---|---|---|
| 2026-09-18 | Setup: Git, VS Code, R, RStudio, Repo | — | ✅ erledigt |
| 2026-09-25 | R rechnet: Kennzahlen & Verteilungen | [`2026-09-25__r-kennzahlen-und-verteilungen/`](2026-09-25__r-kennzahlen-und-verteilungen/) | ✅ erledigt |
| 2026-10-02 | n über k, Binomialverteilung & R-Einstieg | [`2026-10-02-binomialkoeffizient-pascalsches-dreieck/`](2026-10-02-binomialkoeffizient-pascalsches-dreieck/) | ✅ erledigt |
| 2026-10-09 | OpenCode: Prompt verfassen | [`2026-10-11/`](2026-10-11/) | ✅ erledigt |
| 2026-10-16 | KM5-01: Alle R-Aufgaben (Pascalsches Dreieck, Binomialverteilung) | [`2026-10-16_KM5-01-binomialkoeffizient/`](2026-10-16_KM5-01-binomialkoeffizient/) | ✅ erledigt |
| 2026-10-23 | Wunschthemen für die statistische Bearbeitung | [`2026-10-23_wunschthemen/`](2026-10-23_wunschthemen/) | ✅ erledigt |
| 2026-11-06 | Chi-Quadrat-Test an den Betriebsdaten | [`2026-11-06_rbasics_chisq/`](2026-11-06_rbasics_chisq/) | ✅ erledigt |
| 2026-11-08 | Read/Write: Excel einlesen, CSV schreiben | [`2026-11-08_chisq/`](2026-11-08_chisq/) | ✅ erledigt |
| 2026-11-27 | Recherche: Gewalt gegen Frauen — EU-Vergleich & Nationalitäten | [`2026-11-27_frauengewalt-nationalitaet/`](2026-11-27_frauengewalt-nationalitaet/) | ✅ erledigt |
| 2026-12-09 | Praxistest: Bäckerei — Chi-Quadrat in R und Excel (Aufgaben 1–4) | [`2026-12-09__baeckerei/`](2026-12-09__baeckerei/) | ✅ erledigt |

---

## Kurzfassung: Frauengewalt-Recherche (2026-11-27)

- **Frage:** Gibt es eine österreichische Studie, die Gewalt gegen Frauen nach
  Nationalität aufschlüsselt?
- **Befund:** Nein. Die Prävalenzstudie der Statistik Austria erhebt keine
  Täter-Nationalität. Nationalitätendaten gibt es nur in der PKS
  (Tatverdächtige) und in der IKF-Frauenmordstudie.
- **Kernzahlen:** 34,5 % der Frauen (18–74) haben körperliche und/oder sexuelle
  Gewalt erlebt. Im EU-Vergleich liegt Österreich bei 35,7 % (EU-27: 30,7 %).
  Bei § 201 Vergewaltigung 2025: 46,9 % ausländische Tatverdächtige;
  5,8 % aller Tatverdächtigen waren Asylwerber.
- **Details, Methodik und Quellen:**
  [`2026-11-27_frauengewalt-nationalitaet/README.md`](2026-11-27_frauengewalt-nationalitaet/README.md)

---

## Repo-Struktur

```text
PMM/
├── 2026-09-25__r-kennzahlen-und-verteilungen/
│   ├── README.md          # Kennzahlen, pnorm, Histogramm
│   ├── analyse.R
│   └── histogramm.png
├── 2026-10-02-binomialkoeffizient-pascalsches-dreieck/
│   ├── README.md          # sd/var, n-1, dbinom
│   └── analyse.R
├── 2026-10-11/
│   ├── README.md          # Kurzfassung der Aufgabe
│   ├── PROMPT.md          # OpenCode-Prompt
│   └── ANSWER.md          # Antwort: R in der 3. Klasse
├── 2026-10-16_KM5-01-binomialkoeffizient/
│   ├── README.md          # alle Lösungen
│   ├── analyse.R
│   └── verteilung.png
├── 2026-10-23_wunschthemen/
│   └── README.md          # vier Wunschthemen mit Daten + R-Idee
├── 2026-11-06_rbasics_chisq/
│   ├── README.md          # Chi-Quadrat: alle Antworten
│   ├── main.R
│   ├── data/
│   │   ├── main.R
│   │   └── betriebsdaten.csv
│   └── ergebnisse/
│       ├── kreuztabelle.csv
│       ├── erwartet.csv
│       └── chisq.csv
├── 2026-11-08_chisq/
    ├── README.md          # read_excel -> write_csv
    ├── scripts/
    │   ├── analyse.R
    │   └── erzeuge_excel.R
    ├── data/
    │   └── betriebsdaten.xlsx
    └── output/
        ├── betriebsdaten.csv
        └── kennzahlen.csv
├── 2026-11-27_frauengewalt-nationalitaet/
    ├── README.md          # Recherche: Österreich, EU, Nationalitäten
    └── daten/             # 5 CSVs (EU-Vergleich, Prävalenz, PKS, Femizide)
└── 2026-12-09__baeckerei/
    ├── README.md          # Praxistest: alle Antworten zu Aufgaben 1–4
    ├── analyse.R          # Einlesen, is_ok, Kreuztabelle, Chi-Quadrat
    ├── baeckerei.xlsx     # Excel-Auswertung mit Formeln
    ├── studierende.R      # Aufgabe 4: Original-Skript
    ├── studierende_auswertung.R
    ├── daten/
    │   ├── teiglinge.csv
    │   └── studierende.csv
    └── ergebnisse/
        ├── kreuztabelle.csv
        └── chisq_test.txt
```

---

## Schnellstart

**RStudio:** Bei `2026-11-06_rbasics_chisq`, `2026-11-08_chisq` und
`2026-12-09__baeckerei` die jeweilige `.Rproj`-Datei öffnen und das Skript
ausführen. Bei den älteren Datums-Ordnern das Arbeitsverzeichnis auf den
Repo-Root setzen (`setwd("C:/Schule/PMM-GRG/PMM")`) und das Skript von dort
starten.

**Kommandozeile (im Repo-Root):**

```sh
Rscript 2026-09-25__r-kennzahlen-und-verteilungen/analyse.R
Rscript 2026-10-02-binomialkoeffizient-pascalsches-dreieck/analyse.R
Rscript 2026-10-16_KM5-01-binomialkoeffizient/analyse.R

cd 2026-11-06_rbasics_chisq
Rscript main.R

cd ../2026-11-08_chisq
Rscript scripts/analyse.R

cd ../2026-12-09__baeckerei
Rscript analyse.R
```

---

## Spickzettel: R für eine Messreihe

Die folgenden Snippets fassen die wichtigsten R-Befehle aus dem
Unterricht zusammen.

```r
# Gesamte statistische Übersicht einer Messreihe
daten <- c(12.3, 12.5, 11.9, 12.8, 12.1, 12.4, 12.0)
summary(daten)
sd(daten) # Standardabweichung

# Boxplot und Histogramm in einer Ansicht
par(mfrow = c(1, 2))
boxplot(daten, main = "Toleranz-Boxplot", col = "lightblue")
hist(daten, main = "Häufigkeitsverteilung", col = "lightgreen")

# Normalverteilung: µ = 100, σ = 2. Wahrscheinlichkeit für Wert > 103
pnorm(103, mean = 100, sd = 2, lower.tail = FALSE)

# Stichprobenvergleich zweier Maschinen
maschine_A <- c(10.1, 10.2, 9.8, 10.0, 10.1)
maschine_B <- c(9.5, 9.7, 9.6, 9.4, 9.8)

# Einfache lineare Regression: Ausschuss in Abhängigkeit von der Temperatur
temp <- c(180, 190, 200, 210, 220)
ausschuss <- c(5.2, 4.1, 3.0, 2.8, 1.9)

modell <- lm(ausschuss ~ temp)
summary(modell) # Zeigt R², Koeffizienten und p-Werte
```

---

## Verwendete Daten

- `2026-11-06_rbasics_chisq/data/betriebsdaten.csv` — 120 Messungen,
  3 Maschinen (M1–M3), Sollmaß 10,00 mm, Toleranz ± 0,15 mm;
  4 fehlende Messungen (`NA`).
- `2026-11-08_chisq/data/betriebsdaten.xlsx` — dieselben Daten als
  Excel-Datei für die Read/Write-Aufgabe.

---

## Hinweise

- Die R-Skripte sind so geschrieben, dass sie auch ohne `tidyverse`
  laufen (Base R); `readxl` wird nur für die Excel-Aufgabe benötigt.
- `readr::write_csv()` wird verwendet, wenn verfügbar; andernfalls
  greift automatisch `write.csv(..., row.names = FALSE)`.
- Alle Ergebnisse in den READMEs wurden mit den Skripten in diesem Repo
  erzeugt und geprüft.
