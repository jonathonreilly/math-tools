---
name: Near-tight orbit frames give a sparse cover
does: Select few translates whose projected images miss only a controlled fraction of the target dimension.
use_when: You have an almost sharp second moment of overlaps and a cost for each translate used.
kind: local-to-global
field: Automorphic forms and linear algebra
status: proved
checked: Codex derived a greedy bound with explicit rounding from the two displayed estimates. No trace formula checked.
source: https://arxiv.org/pdf/2612.09198 §7.2, pp. 27–28, (7.5)–(7.6), and https://github.com/lsernau/grh-lean/blob/main/grh/GUIDE.md Theorem B
found: 2026-12-22
---

## Statement

**PROVED** (formal move in §7.2, with explicit sufficient rounding). Let a finite group $G$ act unitarily on a finite-dimensional Hilbert space, $e$ commute with the action and project orthogonally onto a space of dimension $d>0$. Let $P$ map a Hilbert space of dimension $m>0$ linearly into the ambient space. For $0<\varepsilon<1/16$ assume, in Hilbert–Schmidt norm,
$$\|eP\operatorname{pr}_U\|^2\ge\dim U-\varepsilon m\quad\text{for every source subspace }U,\qquad
d\sum_{g\in G}\|P^*gP\|^2\le |G|(1+\varepsilon)m^2.$$
Then at most $\lceil (5d/2m)\log(1/(16\varepsilon))\rceil$ translates of $eP$ span dimension at least $(1-16\varepsilon)d$. Restricting sources afterward by codimension $r$ loses at most $r$ per chosen translate.

## Why it works

**CHECKED** Set $A=|G|^{-1}\sum_g gPP^*g^*$. Expanding the square gives $\|A\|^2\le(1+\varepsilon)m^2/d$. For current span $W$ of dimension $\alpha d$, some $g$ has $\|\operatorname{pr}_W gP\|^2\le\operatorname{tr}(\operatorname{pr}_W A)\le m\sqrt{\alpha(1+\varepsilon)}\le m(1+\alpha+\varepsilon)/2$. Apply the **all-subspaces** bound to $U=(egP)^{-1}W$. On $U$ the projected image is already in $W$, so $\dim U\le m(1+\alpha+3\varepsilon)/2$. As long as $1-\alpha>16\varepsilon$, rank gained exceeds $2m(1-\alpha)/5$. Codimension decreases geometrically, giving the count. Initially the hypotheses force $m/d\le (1+\varepsilon)/(1-\varepsilon)^2$ by the target trace bound.

## Limits

A constant-factor second moment leaves a macroscopic hole. The conclusion counts dimensions, with no lower frame bound for the chosen maps. In the arithmetic application near-isometry and a relative trace formula are substantive inputs only outlined by Banks.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try translates of gauge-invariant local probes in a finite energy band. First look for a missed singlet at arbitrarily low energy. One missed direction can carry the entire slow tail. This is a diagnostic unless a weighted trace bound for the complement is available.
- Quantum ergodicity (2026-12-22) — ARGUED. Test orbit overlaps in a spectral window. Dimension coverage alone cannot give unique ergodicity.
