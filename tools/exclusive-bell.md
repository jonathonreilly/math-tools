---
name: Shared projection budgets for network Bell inequalities
does: Turn mutually exclusive sign forms into a tight joint bound for multiple correlations with one common measurement.
use_when: Several root-weighted correlations use the same observer settings and disjoint source sets at the selected parties.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the sign expansion, Bessel budget, optimal powers and simultaneous Clifford realization by hand.
source: https://arxiv.org/pdf/2612.40384v1 Theorems 1–2, pp. 2–3, supplement §§A.1–A.4, PDF pp. 10–13
found: 2026-12-26
---

## Statement

**PROVED.** Take a finite network of independent sources, each reaching at least two parties. Select $k\ge2$ parties with nonempty pairwise disjoint source sets. All parties have finitely many binary measurements with outcomes $\pm1$. In each group $j$, use real linear forms $R_{\alpha j}$ on party $\alpha<k$ and $D_{jr}$ on the last selected party. Allow a scalar identity instead of a form. For each deterministic sign assignment at that party, at most one $D_{jr}$ in the group is nonzero. Let $B_j$ be the product of one observable at each remaining party, using distinct inputs for distinct groups at every such party. Put
\[
 T_{jr}=\langle B_j D_{jr}\prod_{\alpha<k}R_{\alpha j}\rangle,\quad
 S=\sum_{jr} w_{jr}|T_{jr}|^{1/k},\qquad w_{jr}\ge0 .
\]
For each selected party choose one variable shared over all groups. Classically choose a distribution on deterministic sign lists and evaluate a coefficient vector $c$ by $f(c)=\mathbb E|c\cdot\epsilon|$. Quantum mechanically choose a real positive semidefinite correlation matrix $Q$ with unit diagonal and use $f(c)=\sqrt{c^tQc}$. In either case $f(cI)=|c|$. Form $z_{jr}=w_{jr}(f(D_{jr})\prod_{\alpha<k} f(R_{\alpha j}))^{1/k}$. The exact maximum of $S$ is the maximum of $\sum_j\|z_j\|_q$ over these variables, $q=1$ classically and $q=2k/(2k-1)$ for finite-dimensional quantum strategies.

## Why it works

**CHECKED.** For a pair of homogeneous rows $g,h$, sign exclusivity says $g\cdot h=0$ and $g_xh_y+g_yh_x=0$ for $x\ne y$ by coefficient extraction on the cube. Thus the operators anticommute for arbitrary self-adjoint involutions. A binary contraction $A$ dilates to $A\otimes Z+\sqrt{I-A^2}\otimes X$ with a fixed ancilla. In a purification the $D_{jr}\psi$ are real-orthogonal. Bessel applied to the common vector $B_j\prod R_{\alpha j}\psi$ and source independence give $\sum_r t_r^2\le1$ for $t_r=|T_{jr}|/(f(D_{jr})\prod f(R_{\alpha j}))$, taking zero at zero denominators. Hölder is tight for $t_r^2=z_{jr}^q/\sum z_{jr}^q$ in a nonzero group.

Represent Gram vectors by Clifford matrices $\Gamma(v)$ with anticommutator $2(v\cdot w)I$. Use a separate maximally entangled pair from each selected party to a partner on one incident source. At each partner multiply transposed normalized forms, using $\sum_r t_r D_{jr}/f(D_{jr})$ at the last pair, omitting zero denominators. Its square is identity, and normalized traces realize the projections. Zero groups may use identities. Classically send independent sign lists to partners and multiply signs, using the sign of the only active last row.

## Limits

A shared source between selected parties can spoil norm factorization. Reusing a partner's input across groups can spoil simultaneous attainment. The later optimal violation ratios were not checked.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** A joint Bessel bound on two colour directions could improve separate estimates only if the operators act on the same test vector. Check gauge projection first. A single Pauli insertion averaged over conjugations vanishes. No available independent-source construction for Wilson slices.
