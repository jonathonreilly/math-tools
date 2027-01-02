---
name: Shifted Helmholtz weights for the Knabe criterion
does: Certifies a periodic gap from an open-box gap and gives a finite-size floor for this product method.
use_when: A frustration-free projection sum has nearest-neighbour indexing and disjoint bonds commute.
kind: decay-and-gaps
field: Quantum many-body theory
status: proved
checked: CHECKED by the reader for the shift, anticommutator cost and elimination of normalized means.
source: https://arxiv.org/pdf/2612.35848 pp. 2–4, Theorems 1–2, (10)–(19), Appendices A–C
found: 2026-12-26
---

## Statement

PROVED. On a $D$-torus of integer side $L$, $D\ge2$, let a finite-dimensional Hamiltonian be the sum of orthogonal projections indexed by nearest-neighbor bonds, commuting on disjoint bonds and killing a common nonzero vector. Let $\gamma$ bound below every positive eigenvalue on every translate of $\{0,\ldots,\ell\}^D$ using internal bonds. For $K=D+5,\ 4K\le\ell<L/2$ put
\[
T=\frac{e K^3}{2(D+3)^2\ell^2}(1+18K/\ell)e^{(D-1)/\ell}.
\]
If $\gamma>T$, every positive periodic eigenvalue is at least $e^{-1-(D-1)/\ell}(\gamma-T)$.

Also, for **any** positive symmetric midpoint-unimodal bond and site vectors $c,d$ of lengths $\ell,n=\ell+1$ with $P^2\ge\max(A_cQ_d,Q_cA_d)$, write $S,Q,A$ for sum, squared norm and adjacent-product sum, $P=\sum_{j=0}^{\ell-1}c_jd_j$. The product threshold
\[
t=\frac{\ell}{S_c^2}(Q_c-2A_c+P^2/Q_d)(nQ_d/S_d^2)^{D-1}
\quad\text{satisfies}\quad
\ell^2t\ge(\ell/n)^3\,B/(1+2\sqrt B/n)^{D+1},\quad
B=(D+1)^{D+1}/(2D^D).
\]

## Why it works

PROVED. Take $r=\ell/(\ell+K)$, $c_j=1-(r^{j+1}+r^{\ell-j})/(1+r^{\ell+1})$, zero outside. Set $d_i=(c_{i-1}+c_i)/2+z$ at the first positive equality of either overlap inequality. Weight each bond by $c$ along it and $d$ in every transverse coordinate. In translated squares raise disjoint coefficients to the perpendicular coefficient by positivity. For consecutive collinear bonds use $\{p,q\}\ge-p-q$, counting two neighbours. The local gap and Cauchy–Schwarz over translations supply the mean-weight square.

CHECKED. Put $\delta=1-A_c/Q_c$, $X=S_c^2/(nQ_c)$, $Y=S_d^2/(nQ_d)$. Padding $c$ with zero makes the unit vectors have squared overlap at least $1-\delta$, so $Y\le X+2\sqrt\delta$. Direct substitution gives $tXY^{D-1}\ge\ell\delta/n$. For $n^2\delta<B$ use the paper's interpolation $2n^2\delta(1-X)\ge1$ and maximize $(1-X)(X+2\sqrt B/n)^D$. For $n^2\delta\ge B$ simply use $X,Y\le1$.

## Limits

This floor applies to that threshold functional only. No ground-state uniqueness. I did not replay the authors' Lean code, the interpolation proof or all finite-size estimates. The added floor can rule out optimizing the shift further before computing it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed for direct link indexing. Opposite edges of a plaquette are disjoint but their updates interact. Even after regrouping, test the local gap against the floor and supply a conversion from dynamics to physical transfer.
- Higher-dimensional AKLT gap problems (2026-12-26) — ARGUED, untested. Check for boundary modes below the floor first.
