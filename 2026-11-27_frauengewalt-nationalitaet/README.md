# 2026-11-27 — Gewalt gegen Frauen: Österreich, EU und Nationalitäten

**Anlass:** Recherche-Auftrag zur Frage, ob es eine österreichische Studie gibt,
die „Gewalt gegen Frauen“ nach der Nationalität der Täter aufschlüsselt — und
was die Daten tatsächlich hergeben.

**Abgabe:** dieser Ordner im PMM-Repo (`README.md` + `daten/` mit 5 CSVs).

---

## 1. Ausgangsfrage

> Gibt es eine Studie aus den letzten Jahren, die zeigt, welche Nationalität
> bei Gewalt gegen Frauen in Österreich den höchsten Anteil hat — bzw. wie
> Österreich im Vergleich zu anderen Ländern dasteht?

Hintergrund ist eine mediale/politische Debatte, in der immer wieder Zahlen wie
„X % der Täter sind Ausländer“ oder „300 Vergewaltigungen pro Jahr durch
Migranten“ kursieren. Die Frage ist ein Lehrbuch-Fall dafür, wie man von einer
Schlagzeile zu einer belastbaren Aussage kommt.

---

## 2. Kurzbefund

**Eine Studie, die Frauen in Österreich nach Nationalität befragt und daraus
„Gewaltanteile pro Nationalität“ errechnet, existiert nicht.**

- Die große **Prävalenzstudie** (Statistik Austria, Erhebung 2020/21,
  publiziert 2022) befragt Frauen **unabhängig von der Staatsangehörigkeit**
  und erhebt **nicht** die Nationalität des Täters.
- **Nationalitätendaten** gibt es nur in der **Polizeilichen Kriminalstatistik
  (PKS)** — dort sind es *Tatverdächtige*, also Hellfeld, keine Prävalenz — und
  in der **Frauenmord-Studie des Instituts für Konfliktforschung (2023)**.
- Ein Ranking „Nationalität X ist am gewalttätigsten“ lässt sich daraus **nicht**
  seriös ableiten (Nennerproblem, Hellfeld, „fremd“ ≠ „Migrationshintergrund“).

---

## 3. Daten und Dateien

| Datei | Inhalt | Quelle |
|---|---|---|
| `daten/01_eu_vergleich_frauengewalt.csv` | 27 EU-Staaten + EU-27, 5 Gewaltindikatoren | EU-GBV-Erhebung (Eurostat/EIGE/FRA) |
| `daten/02_oesterreich_praevalenz_2021.csv` | Prävalenzstudie: absolute Zahlen + Prozentwerte | Statistik Austria 2022 |
| `daten/03_oesterreich_vergewaltigung_tatverdaechtige_nationalitaet.csv` | § 201 StGB: Tatverdächtige je Nationalität 2020–2025 | PKS, Beantwortung 4981/AB |
| `daten/04_oesterreich_femizide_taeter_nationalitaet.csv` | Femizide: Nationalität/Migrationshintergrund der Täter | IKF 2023, Tab. B18 |
| `daten/05_oesterreich_pks_zeitreihe.csv` | Zeitreihe: Gewalt in der Privatsphäre, § 201, Tatverdächtige | PKS 2020–2025 |

**CSV-Format:** Trennzeichen `;`, Dezimalkomma, UTF-8 mit BOM.
- Excel (deutsch): direkt per Doppelklick öffnen.
- R: `read.csv2("daten/01_eu_vergleich_frauengewalt.csv")` bzw.
  `readr::read_csv2(...)`.

---

## 4. Ergebnisse

### 4.1 Österreich — Prävalenz (Statistik Austria 2022)

Basis: Frauen 18–74 Jahre, Gewalt ab dem 15. Lebensjahr.

| Indikator | absolut | Prozent |
|---|---:|---:|
| Körperliche und/oder sexuelle Gewalt (in/außerhalb von Partnerschaften) | 1.119.934 | **34,51 %** |
| Körperliche Gewalt | 761.786 | 23,47 % |
| Sexuelle Gewalt | 770.716 | 23,75 % |
| Körperliche/sexuelle Gewalt **in** intimen Partnerschaften | 513.934 | **16,41 %** |
| Psychische Gewalt in Partnerschaften | 1.155.887 | 36,92 % |
| Stalking | 709.958 | 21,88 % |
| Sexuelle Belästigung am Arbeitsplatz | 736.613 | 26,59 % |

Also: **etwa jede dritte Frau** hat körperliche und/oder sexuelle Gewalt erlebt.

### 4.2 EU-Vergleich — wo steht Österreich?

Indikator: körperliche Gewalt/Drohung und/oder sexuelle Gewalt durch
irgendeinen Täter, Lifetime.

| Land | Anteil |
|---|---:|
| Finnland | 57,1 % |
| Schweden | 52,5 % |
| Ungarn | 49,1 % |
| Dänemark | 47,5 % |
| Luxemburg | 45,4 % |
| **Österreich** | **35,7 %** |
| EU-27 | 30,7 % |
| Polen | 16,7 % |
| Bulgarien | 11,9 % |

Österreich liegt damit im **oberen Mittelfeld** — nicht an der Spitze.
(Die 35,7 % weichen minimal von den 34,51 % der Statistik Austria ab:
unterschiedliche Datenstände/Gewichtung zwischen nationalem Bericht und
EU-Auswertung.)

### 4.3 Vergewaltigung (§ 201 StGB) — Tatverdächtige nach Nationalität

Aus der parlamentarischen Anfragebeantwortung 4981/AB (Datenstand 10.04.2026):

| Jahr | Tatverdächtige gesamt | Österreicher | Ausländer | Ausländeranteil | davon Asylwerber |
|---|---:|---:|---:|---:|---:|
| 2020 | 867 | 499 | 368 | 42,4 % | 71 (8,2 %) |
| 2021 | 943 | 539 | 404 | 42,8 % | 55 (5,8 %) |
| 2022 | 1.019 | 583 | 436 | 42,8 % | 40 (3,9 %) |
| 2023 | 1.125 | 609 | 516 | 45,9 % | 55 (4,9 %) |
| 2024 | 1.196 | 634 | 562 | 47,0 % | 69 (5,8 %) |
| 2025 | 1.147 | 609 | 538 | 46,9 % | 66 (5,8 %) |

**Top-Nationalitäten 2025** (Anteil an allen 1.147 Tatverdächtigen):
Österreich 609 (53,1 %), Syrien 101 (8,8 %), Afghanistan 53 (4,6 %),
Rumänien 36 (3,1 %), Türkei 34 (3,0 %), Deutschland 31 (2,7 %),
Serbien 22, Russische Föderation 21, Irak 17, Bosnien-Herzegowina 15,
Ungarn 14.

> Das sind **absolute Zahlen**, keine Raten pro 100.000 der jeweiligen
> Bevölkerungsgruppe. Die vollständige Liste (103 Nationalitäten) steht in
> `daten/03_...csv`.

### 4.4 Femizide (IKF 2023, Justizakten 2016–2020, n = 124 Täter:innen)

| Gruppe | Anzahl | Prozent |
|---|---:|---:|
| Österreichische Staatsangehörigkeit | 90 | 72,6 % |
| davon mit Migrationshintergrund | 19 | 15,3 % |
| Ausländische Staatsangehörigkeit | 31 | 25,0 % |
| davon EU-Mitgliedstaaten | 8 | 6,5 % |
| davon Drittstaaten | 21 | 16,9 % |
| davon staatenlos | 2 | 1,6 % |
| keine Angabe | 3 | 2,4 % |

**40,3 %** der Täter hatten insgesamt einen Migrationshintergrund (breitere
Definition, inkl. eingebürgerte Österreicher). Zum Vergleich: Der Anteil der
Wohnbevölkerung mit Migrationshintergrund lag 2020 bei **24,4 %**.

---

## 5. Methodik & Fallstricke

Diese Punkte sind der eigentliche Lehrstoff — und gehören zur Interpretation
dazu:

1. **Tatverdächtig ≠ Täter ≠ Verurteilter.** Die PKS zählt Anzeigen und
   ermittelte Verdächtige, nicht rechtskräftige Verurteilungen.
2. **Hellfeld, nicht Realität.** Bei sexualisierter Gewalt liegt ein großer
   Teil im Dunkelfeld; die meisten Betroffenen zeigen die Tat nie an.
3. **„Fremd“ ist keine soziale Kategorie.** Darunter fallen deutsche
   EU-Bürger, rumänische Pflegekräfte, syrische Asylwerber, Touristen und
   US-Studenten. „Migrationshintergrund“ wird in der PKS **gar nicht** erfasst.
4. **Nennerproblem.** Österreichische Staatsbürger stellen rund 80 % der
   Bevölkerung (1.1.2024: 7,36 von 9,16 Mio.). Ein Ausländeranteil von 47 %
   bei Tatverdächtigen ist daher überproportional — aber ohne alters- und
   geschlechtsspezifische Nenner ist die Höhe des Effekts nicht sauber
   bestimmbar.
5. **Konfundierung.** Tatverdächtige sind überwiegend jung und männlich;
   Nationalitätengruppen unterscheiden sich stark in dieser Struktur.
   Aggregierte vs. stratifizierte Auswertungen können in entgegengesetzte
   Richtungen zeigen (Simpson-Paradox).
6. **Keine Kausalität.** Aus einer Korrelation zwischen Staatsangehörigkeit
   und Anzeigenzahl folgt kein kultureller oder religiöser Zusammenhang.
7. **Politische Instrumentalisierung.** Die Behauptung „300 Vergewaltigungen
   pro Jahr durch Migranten in Österreich“ ist durch die PKS nicht belegt
   (Faktencheck vienna.at, 2024).

---

## 6. Quellen

- **Statistik Austria — Gewalt gegen Frauen:**
  <https://www.statistik.at/statistiken/bevoelkerung-und-soziales/kriminalitaet-und-sicherheit/gewalt-gegen-frauen>
- **Statistik Austria — Studienband 2021 (PDF):**
  <https://www.statistik.at/fileadmin/publications/Geschlechtsspezifische-Gewalt-gegen-Frauen_2021_barrierefrei.pdf>
- **Statistik Austria — Presseaussendung 25.11.2022 (PDF):**
  <https://www.statistik.at/fileadmin/announcement/2022/11/20221125GewaltgegenFrauen.pdf>
- **IKF — Untersuchung Frauenmorde (2023, PDF):**
  <https://www.bundeskanzleramt.gv.at/dam/jcr:39f7be99-11c8-4e8d-85c5-10e1a2e740f5/studie-untersuchung-frauenmorde-IKF-2023-nB.pdf>
- **EIGE — EU Gender-based Violence Survey:**
  <https://eige.europa.eu/newsroom/eu-gender-based-violence-survey>
- **Eurostat — Gender-based violence:**
  <https://ec.europa.eu/eurostat/web/gender-based-violence>
- **PKS 2024 (Bundeskriminalamt, PDF):**
  <https://www.bundeskriminalamt.at/501/files/pks-24-web3_bf_20250919.pdf>
- **Kriminalitätsbericht 2025 (PDF):**
  <https://www.bundeskriminalamt.at/501/files/kriminalpolizeiliche_anzeigenstatistik_2025_bf.pdf>
- **Anfragebeantwortung 4981/AB — § 201 nach Nationalität 2020–2025 (PDF):**
  <https://www.parlament.gv.at/dokument/XXVIII/AB/4981/imfname_1761167.pdf>
- **Anfragebeantwortung 570/AB — Gewaltdelikte durch Nichtösterreicher 2024 (PDF):**
  <https://www.parlament.gv.at/dokument/XXVIII/AB/570/imfname_1679639.pdf>
- **Nationale Koordinierungsstelle Gewalt gegen Frauen — PKS-Daten 2024 (PDF):**
  <https://www.coordination-vaw.gv.at/dam/jcr:676b18d0-e22b-4f36-9b71-83c8d16b3560/daten_polizei_2024.pdf>
- **Faktencheck vienna.at (2024):**
  <https://www.vienna.at/faktencheck-stimmt-es-dass-in-oesterreich-300-frauen-pro-jahr-von-migranten-vergewaltigt-werden/8999236>

---

## 7. Bezug zur Projektangabe

Die Recherche schließt direkt an
[`Projekte/femizid-taeter-nationalitaet.md`](https://github.com/georgernstgraf/GRG-PMM/blob/main/Projekte/femizid-taeter-nationalitaet.md)
an. Die dort genannten methodischen Punkte (Nennerproblem, kleine n,
Konfundierung, Operationalisierung) sind hier mit konkreten Zahlen hinterlegt:

- **Nennerproblem** → Abschnitt 5.4 und der fehlende Bevölkerungs-Nenner in
  `daten/03_...csv`.
- **Kleine n** → Femizide: 124 Täter:innen über fünf Jahre; Jahresvergleiche
  sind Rauschen (Abschnitt 4.4).
- **Operationalisierung** → Prävalenz (Befragung) vs. PKS (Anzeigen) vs.
  Verurteilung: drei Messinstrumente, drei Ergebnisse.
- **Vom PDF zur CSV** → die fünf CSVs in `daten/` sind aus den
  Original-PDFs/Tabellen extrahiert und maschinenlesbar aufbereitet.
