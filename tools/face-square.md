---
name: Local squares with a face-incidence threshold
does: Lift local spectral inequalities while accounting for repeated diagonal terms.
use_when: Every noncommuting pair occurs together in exactly one small block.
kind: local-to-global
field: Markov chains
status: conditional
checked: Scan author checked the zero-field two-mode veto. No kernel check of the claimed numeric local gap
source: [Bo Chen, §§1–6](https://github.com/bochencs/pc141-ym-c1-4d-su2-uniform-mixing-poincare-055/blob/03f3450005a481f00cd7e16c4c9eda6271d48453/mixing.tex#L45-L83) [§3](https://github.com/bochencs/pc141-ym-c1-4d-su2-uniform-mixing-poincare-055/blob/03f3450005a481f00cd7e16c4c9eda6271d48453/mixing.tex#L141-L184) [finite certificate](https://github.com/bochencs/pc141-ym-c1-4d-su2-uniform-mixing-poincare-055/blob/03f3450005a481f00cd7e16c4c9eda6271d48453/mixing.tex#L264-L351) [2026-12-20 L184–197](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L184-L197)
found: 2026-12-20
---

## Statement

Let $D_i$ be orthogonal projections, $L=\sum D_i$, $L_p=\sum_{i\in p}D_i$, each index on at most $r$ faces, each pair on at most one, and pairs on no face commuting. If $L_p^2\ge kL_p$ for all faces, $k\le1$, then $L^2\ge[1-r(1-k)]L$.

## Why it works

Expand both squares. Uncovered pairs contribute positive products. Pay the lost diagonal at most $r$ times. In an additive/remainder split $A+B$, $A\perp B$, replace a cross-term partner $V$ of $B$ by $V-A\langle A,V\rangle/\|A\|^2$ when $A\ne0$.

## Limits

A positive conclusion requires $k>1-1/r$. The local determinant can hinge on that subtracted square.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Four-dimensional link heat baths have $r=6$. The reported $167/200$ would give $1/100$. At zero exterior fields, coordinate of one link and coordinate of inverse product of the other three give eigenvalue $2-\sqrt{1+3(I_2(t)/I_1(t))^2}$. At $t=8/5$ it fails the threshold. These modes carry color.
