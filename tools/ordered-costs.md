---
name: Factorial bounds from separation of ordered damping costs
does: Control ordered exponential convolutions uniformly through collisions and pay for factorially many time orderings.
use_when: Each event contributes damping on at least one side and individual partial fractions have small denominators.
kind: bound
field: Asymptotic analysis
status: proved
checked: CHECKED by Codex — the real-time simplex estimate and a repeated-return obstruction by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026.pdf §8, integration trees and Ordered cost and contour bounds
found: 2026-12-27
---

## Statement

PROVED. For a time-ordered integral with $r$ events let $c_0,\ldots,c_r$ be its nonnegative real main costs. If $c_i+c_j\ge a|i-j|$ for $a>0$, then the $\ell$th smallest cost is at least $a(\ell-1)/2$, counting multiplicity.

CHECKED real-time consequence. For $L\ge0$ let $\operatorname{Re}C_j=c_j$ and
$$I(L)=\int_{\substack{t_j\ge0\\\sum_{j=0}^r t_j=L}}
 e^{-\sum C_jt_j}\,dt_1\cdots dt_r,\qquad t_0=L-\sum_{j=1}^r t_j.$$
Then $|I(L)|\le(2/a)^r/r!$. If also $\min c_j\ge m$, then $|I(L)|\le e^{-mL/2}(4/a)^r/r!$. One may first subtract any common floor that leaves the pair inequality true and retain its full exponential.

## Why it works

PROVED. Between gaps $i<j$, if each intervening vertex pays at least $a$ either to all earlier gaps or to all later gaps, summing over the $j-i$ vertices pays the pair inequality. The first and last indices of any $\ell$ cheap gaps are at least $\ell-1$ apart.

CHECKED. Eliminate a minimum-cost gap, which has unit Jacobian. Drop its exponential and extend all other integrations to infinity. The ordered lower bounds give the reciprocal factorial. Splitting every cost in half first yields the second bound. Summing over at most $r!$ orders now costs only an exponential. At two identical rates $C$ the exact convolution is $Le^{-CL}$, so bounding separated residues individually would lose uniformity.

## Limits

A common positive floor alone allows $L^r e^{-mL}/r!$, with no comparable factorial gain uniform in $L$. The real bound is a corollary, not the paper's more delicate high-pole estimate on a complex contour. I did not check those contours for every slope regime.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Open for regrouped terms only. In a transfer expansion first resum repeated returns to the same low sector, then ask whether each remaining insertion creates a charge persisting to one end with cutoff-independent cost. Test the ungrouped version with repeated vacuum to fundamental to vacuum excursions. Two vacuum gaps have zero sum at positive separation, so it fails. Even after regrouping, count multiplicities and test the same grouping on U(1).
- Convergence of ordered expansions in constructive field theory (2026-12-27) · ARGUED · Test a family with many nearly equal energies. The pair condition controls how many can be simultaneously cheap.
