---
name: One local twist per place in a volume bound
does: Compare a common Gram volume with different integral witnesses at different places and charge missing columns explicitly.
use_when: The best divisibility witnesses vary with the prime while a large common main term must cancel.
kind: bound
field: Arakelov geometry and automorphic forms
status: proved
checked: Codex checked a number-field specialization by the product formula and checked the cancellation in Proposition 8.1.
source: https://arxiv.org/pdf/2612.09198 Definition 1, Proposition 4.1 pp. 13–16, §§7.1–7.3 and Proposition 8.1
found: 2026-12-22
---

## Statement

**PROVED** (finite number field specialization). Work over a number field $K$, using natural logarithms and places with absolute values extending those of $\mathbb Q$ and weights $n_v=[K_v:\mathbb Q_v]/[K:\mathbb Q]$. For a family $a_v$ at finite places write $h(a)\le b$ if a common $H\in K^\times$ has
$$\sum_{v\mid\infty}n_v\log|H|_v+\sum_{v\nmid\infty}n_v\log^+|Ha_v|_v\le b.$$
Use nonzero Gram determinants $G_0,G_v\in K$ for a common basis $(y_1,\ldots,y_r,z_1,\ldots,z_k)$ in the untwisted and locally twisted metrics. Assume $|G_0|_v\le\exp(c+kb_1)$ at each infinite place. At each finite place choose an index factor $d_v\ne0$ and scaling factor $s_v\ne0$ in $K$ with
$$ |d_v^2 s_v^k G_v|_v\le1,\quad \sum_{v\nmid\infty}n_v\log^+|d_v|_v^{-1}\le\delta,\quad h(1/s)\le b_2,\quad h(G_0/G_v)\le b_3.$$
Then $c+2\delta+k(b_1+b_2)+b_3\ge0$. In this notation $s$ already scales the **squared** length.

## Why it works

**CHECKED** Multiply the witnesses for $1/s$ (to power $k$) and $G_0/G_v$ by $G_0$ and apply the product formula to this single global number. At each finite place factor out $d_v^2s_v^kG_v$. The remaining denominator costs $2\delta$. A change of basis contributes the same squared determinant to both volumes, so ratios can be estimated on a convenient basis. For Hermitian forms at split places check integrality also at the conjugate place.

**PROVED** The application obtains many short columns from a chain of theta lifts, paying the colength of a common divisible module. A different twist can minimize losses for the lower bound. In abstract notation if $n\le d$, $n\ge d/2$, $H,E,I\ge0$, and $d(H-3E)\le n(H-mR+E)+2dI$, cancellation gives $mR\le8E+4I$. The gain only comes when the repeated signal grows faster than these costs.

## Limits

Do not choose a new global multiplier for each prime. An omitted column still costs its completion. Banks outlines the deep theta, integral and special-value estimates. I did not verify those. This version avoids the paper's more general complex embedding formalism.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use. Haar integrals with continuous coupling supply no common arithmetic lattice. An uncancelled extensive normalization also destroys the proposed amplification.
- Zero-free regions for other L-functions (2026-12-22) — ARGUED. Test whether the same short source works simultaneously for all allowed local twists.
