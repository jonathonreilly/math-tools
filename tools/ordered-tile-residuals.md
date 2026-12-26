---
name: Residuals ordered by first cluster contact
does: Bound a cluster sum of dependent local prediction errors without a stopping-time independence assumption.
use_when: A cluster discovers disjoint tiles before using their internal edges and only some vertices count as mass.
kind: concentration
field: Random-cluster models
status: proved
checked: Codex checked exterior measurability, cross-term sign and tail summation
source: https://hexagonmath.org/2612.08037v1 §4 Two large clusters, tile lemma adapting Wu–Yang, and §5
found: 2026-12-26
---

## Statement

**PROVED** Take the free random-cluster measure on a countably infinite connected graph, \(1\le q<2\), weights \(e^{\beta J_{xy}}-1\) with \(\beta>0,\ J_{xy}=J_{yx}\ge0,\ \sum_yJ_{xy}<\infty\). Assume all clusters finite a.s. Fix \(V_0\) and disjoint finite tiles \(H_i\subset V_0\) with specified \(x_i,y_i\in H_i\). Let \(F_i\) be their connection using internal edges, \(r_i=P(F_i\mid\text{all noninternal edges of }H_i)\), \(\xi_i=r_i-1_{F_i}\), and \(\nu(C)=|C\cap V_0|\). For every vertex \(z\), integer \(n\ge1\),
\[
 E\frac{|\sum_{i:H_i\cap C_z\ne\varnothing}\xi_i|}{\max(n,\nu(C_z))}\le3/\sqrt n .
\]
For \(Y_i=\sum_{C:C\cap H_i\ne\varnothing}\min(\nu(C)/n,1)\),
\(E[\xi_iY_i]\ge P_{H_i}^{\rm free}(F_i)P(D_i)\), where \(D_i\) means distinct clusters at \(x_i,y_i\), both of mass at least \(n\).

## Why it works

**CHECKED** Order tiles by open distance from \(z\), breaking ties deterministically. Whether \(j\) precedes \(i\) and \(i\) ranks at most \(m\) is determined without using edges internal to \(i\). Such edges enter a path only after first contact. Conditional on that exterior, \(\xi_i\) is centered decreasing and \(\xi_j\) increasing, by boundary monotonicity. **CITED** Conditional FKG makes each ordered cross term nonpositive. The first \(m\) terms thus have second moment at most \(m\). There are at most \(\nu(C_z)\) hits. Expand \(1/M=\sum_{m\ge M}1/[m(m+1)]\) with \(M=\max(n,\nu(C_z))\) and sum \(\sqrt m/[m(m+1)]\) from \(n\). For the second bound \(Y_i-1_{D_i}\) decreases under internal openings because destroying \(D_i\) merges two saturated clusters.

## Limits

Tiles must lie in the counted set. The later iteration uses a **CITED** Wu–Yang separation inequality. I did not verify that preprint. The residual calculation itself does not require the separation exponent.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Testing a seam by residuals requires a sign for the ordered conditional covariance. A character expansion with signed recouplings gives no FKG justification. Stop there unless a direct sign proof is found.
- **ARGUED** Critical random-cluster continuity with quadratic growth. The paper's midpoint iteration requires a mass growth factor strictly above four, incompatible with that volume growth.
