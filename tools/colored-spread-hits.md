---
name: Amplifying a spread hit by random coloring
does: Makes a second-moment hit exponentially likely by freezing a coloring into independent trials.
use_when: A random partial prescription rarely contains any fixed pattern and the full sample has independent coordinates.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: Reader derived the arbitrary-alphabet form by expanding the agreement moment. The path-game application was not replayed.
source: Spread lemma and color proof https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000177-cutting-planes-need-large-coefficients/tex/adversary.tex#L45-L56 | Adaptive extension https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000177-cutting-planes-need-large-coefficients/tex/adversary.tex#L86-L96
found: 2026-12-22
---

## Statement

PROVED · Parameterized form of the proof. Let \(Y\) have independent uniform letters from an alphabet of size \(d\) on a finite set. A law on partial words \(B\) of size at most \(s\) satisfies \(\Pr(\gamma\subseteq B)\le p^{|\gamma|}\) for every prescribed partial word. For every integer \(h\ge1\),
\[
\Pr[Y\text{ extends no word in the support}]\le
\exp\{-h/(1+(dh-1)p)^s\}.
\]
In particular \(sdhp\le1\) gives \(\exp(-h/e)\).

## Why it works

CHECKED · Independently color positions uniformly in \(h\) colors. For color \(i\) average \((dh)^{|B|}\) times the indicator of a correct monochromatic occurrence over \(B\). The score has mean one. For its second moment incompatible pairs contribute zero. Other pairs give \((dh)^{|B\cap B'|}\) with \(B'\) independent. Expand as a sum over subsets \(\gamma\subseteq B\) of \((dh-1)^{|\gamma|}1_{\{\gamma\subseteq B'\}}\). The moment is at most \((1+(dh-1)p)^s\). Cauchy–Schwarz gives the reciprocal as a success floor. Freeze a coloring whose **sum** of conditional success probabilities is at least \(h\) times this floor. Under that coloring the success events use disjoint letters. Multiply failure probabilities.

## Limits

CHECKED · No individual color has a promised floor after freezing. The final independence is essential. For example, if all letters are a single shared fair bit and the support asks for a zero at one uniformly chosen site, the miss probability stays \(1/2\) as the number of sites increases. CITED · The note relates this to the spread lemma of Alweiss, Lovett, Wu and Zhang.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Try disjoint candidate patches for a local repair after conditioning on a separating boundary. First test whether a prescribed patch has a cutoff-independent lower probability. A vanishing minorization or residual links shared across colors kills this application.
