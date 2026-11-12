# 2026-10-11 — OpenCode: Prompt & Antwort

**Aufgabe (2026-10-09):** Mit OpenCode die Frage beantworten:
„Welche Inhalte der 3. Klasse lassen sich mit R effizienter lösen?“
Dafür einen eigenen Prompt formulieren und beide Teile im PMM-Repo
abgeben.

**Abgabe:**

- [`PROMPT.md`](PROMPT.md) — der selbst formulierte Prompt
- [`ANSWER.md`](ANSWER.md) — die Antwort von OpenCode

---

## Kurzfassung der Antwort

R ersetzt nicht das statistische Verständnis, aber es übernimmt die
Rechen-, Tabellen- und Zeichenarbeit. Der größte Effizienzgewinn liegt
in fünf Bereichen:

1. **Wahrscheinlichkeitsverteilungen** — `d/p/q/r`-Familie statt
   Tabellen und Standardisieren.
2. **Parameter & Schätzwerte** — `summary()`, `mean()`, `sd()`, `IQR()`
   und Simulation statt händischer Summen.
3. **Zufallsstreu- & Vertrauensbereiche** — `t.test()`, `qnorm()`,
   `qt()`, `qchisq()` statt Tabellen.
4. **Auswertung & Darstellung von Prüfergebnissen** — `ggplot2` für
   Histogramm, Boxplot und QQ-Plot.
5. **Lebensdauerverteilungen** — `pweibull()`, MTTF-Formel und
   `fitdistrplus` statt händischer Kurven.

**Grenzen:** Verständnis, Interpretation, Verteilungsannahmen und
Prüfungssituationen ohne Laptop bleiben Denk- bzw. Handarbeit. R ist
Werkzeug, nicht Ersatz für die Grundlagen.

Die vollständige, ausführliche Antwort mit R-Snippets, Vergleichstabelle
und Fazit steht in [`ANSWER.md`](ANSWER.md).
