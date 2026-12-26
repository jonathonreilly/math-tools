---
name: Sharp occupancy line for three-point determined permutations
does: Bounds a permutation family by its excess graph support, with separate lines for one and two starting permutations.
use_when: Distinct maps agree in at most two places and each forbidden cell has a cost.
kind: counting
field: Permutation arrays and tensor geometry
status: proved
checked: CHECKED by Codex by expanding the slack, checking the three-symbol case and both endpoints.
source: https://hexagonmath.org/2612.08204v1, §§1–3, At least two permutations and Counting with three prescribed images
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a nonempty family of bijections between two $(q+1)$-sets, integer $q\ge2$, any two agreeing at at most two inputs. Put $t=|G|$, $h=|\bigcup_{g\in G}\mathrm{graph}(g)|-(q+1)$, $Q=q(q+1)$ and $\mu=\max(2,q-1)$. Then $Q(t-1)\le(q^3-q-1)h$. For $t\ge2$ one has $h\ge\mu$ and
\[
(Q-\mu)(t-2)\le(q^3-q-2)(h-\mu).
\]
Equality for each line occurs only at its starting point $(0,1)$ or $(\mu,2)$ respectively and the common endpoint $(Q,q^3-q)$. Over a field of order $q$, projectivities attain both extremes.

## Why it works

Take the three smallest column occupancies $a\le b\le c$. Three images determine the map. Two cannot coincide, hence $t\le\min(abc,(q-1)(ab-j))$, where $j$ counts common images of the two smallest columns. Also $q+1+h\ge a+b+(q-1)c$. CHECKED for $q\ge3,b\ge3$ insert $j\ge a+b-q-1$, $c\ge b$. With $d=q^2+1,p=q^3-q-2$, the slack is at least
\[
(b-a)[d(q-1)(b-1)-p]+(q+1-b)[d(q-1)(b-3)+4q].
\]
Both coefficients are positive. For $b\le2$ the three-column bounds give $t-2\le(q-1)(h-q+1)$, using an intersecting pair of two-element columns when $q=3,a=b=c=2$. For $q=2$ two maps sharing a cell fill the opposite square. With $u,v\le2$ additional cells in its row and column, $t\le2+uv\le2+u+v=h$. With no shared cell $3t=3+h$.

## Limits

The full endpoint requires a sharply three-transitive set. CHECKED the projective group acts uniquely on ordered triples, and a nonidentity dilation fixes two points for $q>2$ (use a transposition for $q=2$). CHECKED by enumerating maximal families for all 49 and 7,443 attainable nonempty graph supports at $q=2,3$ respectively. All bound and equality checks passed. Smaller families on the same support strictly reduce the left sides. The tensor deficit also needs the paper’s common-block and completion hypotheses. I did not verify that classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. Gauge transport lacks the finite three-image determination property for an arbitrary family of paths.
