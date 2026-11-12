# 2026-10-23 — Wunschthemen für die statistische Bearbeitung

**Aufgabe über die Ferien:** Die Projekte unter
[`Projekte/fragestellungen-statistik`](https://github.com/georgernstgraf/GRG-PMM/tree/main/Projekte/fragestellungen-statistik)
anschauen und als Abgabe im eigenen Repo Wunschthemen nennen.

**Abgabe:** diese Datei im PMM-Repo.

---

## Meine Wünsche (priorisiert)

### 1. Wie teuer ist Strom in Europa — und wo steht Österreich?

- **Ausgangsfrage:** Wie verteilen sich die Haushalts-Strompreise in den
  EU-/EFTA-Ländern, wo liegt Österreich, und wie hat sich der Preis über
  die Zeit entwickelt?
- **Daten:** `daten/strompreise-eu-haushalte.csv` (Eurostat `nrg_pc_204`,
  kuratiert; Metadaten in `daten/strompreise-eu-haushalte.md`).
- **R-Idee:** Histogramm und Boxplot mit `ggplot2`, Österreich mit
  `filter`/`arrange` herausheben, Zeitreihe Österreich vs.
  EU-Durchschnitt mit `geom_line`.
- **UE-Anker:** UE 1–3 (EDA, R-Toolchain), Brücke zu UE 4–5
  (Verteilungen, Konfidenzintervalle).
- **Warum:** Strompreise sind ein Thema, das jede Familie betrifft; die
  Daten sind offen, gut dokumentiert und man kann sofort mit den
  Werkzeugen aus SA-01/SA-02 arbeiten.

### 2. Verdienen alle Berufe gleich viel? (t-Test & ANOVA)

- **Ausgangsfrage:** Gibt es in den CPS-1985-Mikrodaten
  Lohnunterschiede nach Geschlecht, nach Beruf und nach Region?
- **Daten:** `daten/cps1985.csv` (aus `AER::CPS1985`, n = 534;
  Metadaten in `daten/cps1985.md`).
- **R-Idee:** `t.test(wage ~ sex)`, `aov(wage ~ occupation)` mit
  `TukeyHSD`, Boxplots als Begleitung; Effektstärken und
  Konfidenzintervalle diskutieren.
- **UE-Anker:** UE 6 (t-Tests), UE 8 (ANOVA).
- **Warum:** Das ist der direkte Anschluss an die Tests aus KM7 und zeigt
  den Unterschied zwischen „signifikant“ und „praktisch relevant“.

### 3. Wie stirbt mein Name aus? — Vornamen über die Zeit

- **Ausgangsfrage:** Wie verändern sich die Top-100-Vornamen in
  Österreich seit 1984? Wo steht der eigene Name, und wie schnell kommen
  und gehen Modenamen?
- **Daten:** `daten/vornamen-oesterreich-top100.csv` (Statistik Austria
  OGD, CC BY 4.0; Metadaten in
  `daten/vornamen-oesterreich-top100.md`).
- **R-Idee:** Namen mit `filter` suchen, Rangverlauf mit `geom_line`
  plotten (Rang 1 oben), Anteil am Jahrgang berechnen, mehrere Namen
  vergleichen.
- **UE-Anker:** UE 1–3 (EDA, Zeitreihe), Brücke zu KM5 (Anteile,
  Häufigkeiten).
- **Warum:** Der persönliche Bezug motiviert; gleichzeitig übt man
  Datenfilterung, Zeitreihen und die Interpretation von Rängen vs.
  absoluten Zahlen.

### 4. Kontingenztafeln mit echten Daten (χ²)

- **Ausgangsfrage:** Gibt es in den GSS-Daten (1974–2002) einen
  Zusammenhang zwischen Einstellungen (z. B. „Homosexualität ist immer
  falsch“) und Jahr, Region oder Bildung?
- **Daten:** `daten/gss7402.csv` (aus `AER::GSS7402`; Metadaten in
  `daten/gss7402.md`).
- **R-Idee:** `table()`/`janitor::tabyl()` → Kontingenztafel,
  `chisq.test()` mit und ohne Yates, erwartete Häufigkeiten prüfen,
  `mosaicplot()`; bei kleinen Erwartungswerten `fisher.test()`.
- **UE-Anker:** UE 7 (χ²-Tests).
- **Warum:** Das schließt direkt an die Chi-Quadrat-Stunde vom
  2026-11-06 an und vertieft die Unterscheidung zwischen
  Unabhängigkeitstest und Anpassungstest an echten Umfragedaten.

---

## Reihenfolge

1. **Strompreise** (sofort umsetzbar, gute Visualisierungen)
2. **Vornamen** (persönlich, Zeitreihen)
3. **CPS-Löhne** (t-Test/ANOVA, KM7-Vertiefung)
4. **GSS/χ²** (direkte Fortsetzung der aktuellen Stunde)

Falls nur ein Thema Platz hat, wäre **Strompreise** meine erste Wahl:
Die Daten sind bereits im Repo, die Fragestellung ist klar und man kann
von der EDA bis zum Konfidenzintervall alles daran zeigen.
