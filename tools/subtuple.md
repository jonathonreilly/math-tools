---
name: Subtuple truncation for random flat coverings
does: Bounds the cost of discarding clustered hits and the remaining overlap term simultaneously.
use_when: Rare hits occur in large families sharing a nearly sufficient subset.
kind: concentration
field: Stochastic geometry
status: proved
checked: CHECKED by Codex, cone bound and balancing of both errors by hand
source: https://arxiv.org/pdf/2612.32629v1#page=37 (Lemma 8.5 and Lemma 9.3, pp. 37–38 and 41–42)
found: 2026-12-22
---

## Statement

PROVED. Let $1\le j<d$, $a=d-j$, and sample independently from a continuous density bounded above and bounded away from zero on a compact convex body in $\mathbb R^d$, zero outside. A hit is a $(j+1)$-tuple whose affine span comes within $\epsilon>0$ of a fixed point. Call it clean if each $j$-subtuple spans at distance $>\tau>0$ from that point. Uniformly in the targets, with constants depending on the sampling law and dimensions,

- a hit that is not clean has probability $\le C\epsilon^a\tau^{1/2}$,
- two clean hits at possibly different targets sharing exactly $i$ sample indices, $1\le i\le j$, have joint probability $\le C\epsilon^{2a}\tau^{1/2-a}$.

## Why it works

PROVED. Given the first $j$ points, write $D$ for distance to their span. Projecting orthogonally off its direction leaves an $(a+1)$-dimensional double cone of angle $O(\epsilon/D)$ for the last point. Thus completion costs at most $C(\epsilon/D)^a$. The same projection argument inductively gives $\Pr(D<t)\le Ct^{a+1}$ (start with a ball, integrate the preceding distance's inverse power). Hence $E D^{-a-1/2}<\infty$. On $D\le\tau$ use that moment and a union bound. For two hits condition on the shared points and apply Cauchy–Schwarz, then conditional Jensen to each completion probability. On $D>\tau$ use $D^{-2a}\le\tau^{1/2-a}D^{-a-1/2}$.

## Limits

CHECKED. At $\epsilon^a=(\log n)/n^{j+1}$, $\tau=n^{-1/a}$, multiplying by $O(n^{j+1})$ and $O(n^{2j+1})$ respectively gives errors of order at most $n^{-1/(2a)}$ times one and two logs. Identical tuples need a separate two-target bound. I did not audit the full Poisson limit argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A rare bad plaquette cluster would need a conditional completion bound after shared links are fixed. Gauge constraints can force the last face of a cube given the transported others. Reject a model counting those faces as independent trials.
