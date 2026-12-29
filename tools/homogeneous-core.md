---
name: Closing an interval search at an exact optimizer
does: Use homogeneous dual bounds to exclude all nearby competitors including arbitrarily small perturbations.
use_when: A subdivision search stalls because the equality configuration lies in every remaining box.
kind: computation-to-proof
field: Geometric optimization
status: proved
checked: CHECKED the sufficient weighted row inequality and minimal-radius argument by hand.
source: https://doi.org/10.5281/zenodo.25651409 complete proof pp. 5–6, §5, Propositions 8–9
found: 2026-12-26
---

## Statement

PROVED principle. CHECKED explicit sufficient form. Let \(W_i>0\), \(B=\{|z_i|\le W_i\}\). Every feasible \(z\in B\) satisfies \(F_k(z)\ge0\) for finitely many \(C^1\) functions with \(F_k(0)=0\) exactly. Enclose \(\nabla F_k(B)\) by interval rows \(J_k\). For each coordinate \(i\) and sign \(\sigma=\pm1\), choose nonnegative multipliers (allowed to depend on both) such that for all \(g_k\in J_k\)
\[
 \sum_j W_j |(\sigma e_i+\sum_k\lambda_k g_k)_j|\le\kappa W_i
 \quad\text{with a common }\kappa<1.
\]
Then no nonzero feasible point exists in \(B\).

## Why it works

CHECKED. At \(z\) take the individual mean-value rows on the segment from zero. Adding the weighted constraints bounds \(\sigma z_i\) above by \(\kappa W_i\max_j |z_j|/W_j\). Choose the maximizing coordinate and its sign. The source first localizes with nonhomogeneous boxes, then uses only exact contacts at the optimizer.

## Limits

Exact vanishing cannot be replaced by a small additive error. Quotient continuous symmetries first. The paper's search tree, multipliers and numerical contraction claims were not kernel checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested. A candidate fixed point recursion would need a common weighted contraction after removing all marginal and gauge directions. A surviving unit eigenvector kills this linear certificate. No such recursion is given here.
