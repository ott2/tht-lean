# Reischuk1999: *Komplexitätstheorie, Band I: Grundlagen* (Teubner, 1999)

Passages transcribed by Andras from the print edition, for checking frontier citations (#19067,
alphabet reduction; also the weak/strong time notions for `[weak-strong]`). Elisions (`...`) are
in the transcriptions. Obvious typing slips are corrected, and listed at the end.

## p. 54, Theorem 1.4.10 (Alphabet-Reduktion)

As in the `annote` of the canonical entry `Reischuk1999:Grundlagen` in `refs.bib` (frontier's
key is `Reischuk1999`):

> Jede Sprache in $DTimeSpace_k(T,S)$ kann von einer $O(T)$-zeitbeschränkten und
> $O(S)$-platzbeschränkten $k$-Band DTM akzeptiert werden, die in ihrem Speicher nur ein
> zwei-elementiges Alphabet wie etwa $\{\beta,1\}$ verwendet.

**Beweis** (the whole proof, also on p. 54; confirmed by Andras, 2026-12-21):

> Ähnlich wie bei der Simulation durch die universelle TM läßt sich das Alphabet $\Sigma$ einer
> $k$-Band TM $M$ für eine Sprache $L$ in $DTimeSpace_k(T,S)$ durch binäre Strings fester Länge
> $\log |\Sigma|$ kodieren. Bei dieser Darstellung verwenden wir anstelle der 0 das Blanksymbol
> $\beta$. Die Zeit- und Platzkomplexitäten wachsen dabei nur um einen konstanten Faktor, der von
> der Größe des Bandalphabetes von $M$ abhängt.

## p. 53, Section 1.4.4 (Bandkompression), opening

> In den bei folgenden Abschnitten wollen wir zeigen, daß es bei Komplexitätsuntersuchungen mit
> Hilfe des TM-Modells auf konstante Faktoren bei den Komplexitätsschranken nicht wesentlich
> ankommt.

("bei folgenden" as typed, perhaps "nachfolgenden".) Andras (2026-12-21): the section goes on to
tape reduction; neither Theorem 1.4.8 (Bandkompression) nor Corollary 1.4.9 (the four trivial
time–space relations) says whether the machines have a separate input tape or which alphabets are
assumed, and nothing up to the end of p. 54 fixes the setting of Theorem 1.4.10.

## p. 49, the classes $DTimeSpace_G$

> $\Sigma = \Sigma_E$ sei ein festes endliches Alphabet, $G$ ein Speicher. $\mathcal{M}_G$
> bezeichne die Menge aller TM-Akzeptoren mit Speicher $G$.

> $DTimeSpace_G(T,S) = \{L\subseteq \Sigma^{*} \mid \exists$ $T$-zeit- und $S$-platzbeschränkte
> DTM $M \in \mathcal{M}_G$ mit $L(M) = L\}$

## p. 46, Definition 1.4.2 (time and space measures)

In the print the time and space parts are interleaved; they were transcribed as two pieces, so
the text below is complete for our purposes but not contiguous (`...` marks the joins).

Time:

> Das Zeitkomplexitätsmaß mißt die Anzahl der Rechenschritte einer Maschine. Für eine DTM $M$
> mit Eingabe $X$ ist dies die Länge der Berechnung $C_M(X)$ von $M$, hierfür verwenden wir die
> Notation $time_M(X)$. ... Für eine NTM definieren wir $time_M(X)$ als die maximale Länge der
> Berechnungen von $M$ auf $X$ bzw. $space_M(X)$ als die maximale Anzahl der verwandten
> Speicherzellen. Die Zeitkomplexität und Platzkomplexität von $M$ sind gegeben durch die
> Funktionen $T_M \colon n \mapsto \{time_M(X) \mid X \in \Sigma_E^n\}$ ... $M$ heißt
> $T$-zeitbeschränkt, falls $T_M \le T$, d.h. für alle $X \in \Sigma_E^{*}$ gilt:
> $time_M(X) \le T(|X|)$. ... Ein Akzeptor $M$ heißt schwach $T$-zeitbeschränkt, falls es für
> alle $X \in \Sigma_E^{*} \cap L(M)$ eine akzeptierende Berechnung der Länge höchstens $T(|X|)$
> gibt. Analog sei schwach platzbeschränkt definiert. Ist $\mathcal{C}$ ein Komplexitätsmaß und
> $\mathcal{T}$ eine Menge von Funktionen, so heiße $M$ $\mathcal{T}$-beschränkt bezüglich des Maßes
> $\mathcal{C}$, falls ein $T \in \mathcal{T}$ existiert, so daß $M$ $T$-beschränkt ist
> bezüglich $\mathcal{C}$.

Space:

> Das Platzkomplexitätsmaß $space_M(X)$ zählt die Anzahl der Zellen im Speicher $G$ von $M$, in
> denen die Maschine während der Berechnung auf $X$ Information abspeichert (vergleiche
> Definition 1.1.2). ... $S_M : n \mapsto \max \{space_M(X) \mid X \in \Sigma_E^n\}$. ... Eine
> Maschine ist $S$-platzbeschränkt, falls $S_M \le S$ gilt.

## Definition 1.1.1 (storage tapes)

Not yet transcribed. Andras (2026-12-21): Definition 1.1.1 "quite clearly states that tapes are
one-way infinite". The verbatim sentence, with the head start and the left-end behaviour, is still
to be typed in.

## Definition 1.1.3 (TM-Speicher)

Fragments typed by Andras (2026-12-21); the full text is still to come. The band may be
"einseitig oder zweiseitig unendlich":

> Als Knotenmenge wählt man entweder die natürlichen oder die ganzen Zahlen

## p. 11, Section 1.1.2 (Verschiedene Speichertypen), first item

> $\bullet$ Die $k$-Band TM besitzt als Speicher $k$ lineare Bänder mit je einem Kopf; für
> $k \ge 2$ dies z.B. das Vergleichen oder Kopieren von Strings.

(As typed; the second clause seems to lack a verb, e.g. "erleichtert". The section goes on to
define $h$-Kopf, $d$-dimensionale and Baum-TMs.)

## Section 1.1.2, after the figure of a machine with a 2-dimensional storage

> Bei Maschinen mit mehreren linearen Bändern verzichten wir in der Regel auf ein separates
> Eingabe- und Ausgabeband. Stattdessen wird das erste Arbeitsband gleichzeitig für die Eingabe
> verwendet und ein weiteres für die Ausgabe. Nur in besonderen Fällen, etwa bei Maschinen mit
> einem Einweg-Eingabeband ist diese Vereinfachung nicht möglich. Maschinen, bei denen die
> Eingabe nur einmal von links nach rechts gelesen werden kann und die vor dem Lesen eines neuen
> Eingabesymbols ein weiteres Ausgabesymbol generieren, nennt man on-line-TM.

## pp. 7–8, Definition 1.1.2, and the convention just after it

> ... Die Menge der Speicherzellen, in denen $M$ Information speichert, besteht aus genau den
> Zellen, die während einer Berechnung von einem Kopf betreten werden.

> Aus technischen Gründen sei folgende Vereinbarung getroffen: Wird eine Zelle betreten, aber
> nie wieder verlassen und wird deren Anfangsbeschriftung mit dem Blanksymbol nicht verändert,
> so wird eine derartige Zelle nicht mit berücksichtigt. Dadurch sind auch Berechnungen möglich,
> in denen eine TM ihren Speicher überhaupt nicht benutzt.

## p. 26, Beispiel 1.2.12 (2-Kopf TM)

> $M_1, M_2$ seien Akzeptoren mit $k$ Bändern (ohne separates Eingabeband). Dann kann man eine
> $k$-Band TM $M$ mit 2 Köpfen auf jedem Band konstruieren, die durch parallele Ausführung beider
> Programme die Sprachen $L(M_1)\cap L(M_2)$ bzw. $L(M_1)\cup L(M_2)$ akzeptiert und dabei nicht
> mehr Schritte benötigt als die „langsamere" der beiden Maschinen. Jedes Band wird in zwei Spuren
> unterteilt, die beiden Köpfe eines Bandes arbeiten unabhängig voneinander auf jeweils einer
> dieser Spuren. Der Speicher der Maschine $M_i$ wird auf der Spur $i$ dargestellt.

## Corrected typing slips

`enliches` → `endliches`; `TM_Akzeptoren` → `TM-Akzeptoren`; `verwended` → `verwenden`;
`maschine` → `Maschine`; `Komplextätsschranken` → `Komplexitätsschranken`; `nich` → `nicht` (twice); `$M$ wird auf der Spur $i$` → `$M_i$ …`
(confirmed by Andras: the example uses $M_1$, $M_2$ and $M_i$). In the last
sentence of Definition 1.4.2, the defined notion is "$\mathcal{T}$-beschränkt" (calligraphic, on a
closer look at the print), while "so daß $M$ $T$-beschränkt ist" has a plain $T$; its
$\mathcal{C}$ and $\mathcal{T}$ are the only calligraphic symbols in 1.4.2 (Andras,
2026-12-21). The line
$T_M \colon n \mapsto \{time_M(X) \mid X \in \Sigma_E^n\}$ is as in the print (Andras,
2026-12-21).
