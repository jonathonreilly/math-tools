---
name: Covariance certificates from odds and directional trace bounds
does: Certify contraction for all probability vectors satisfying relative weight caps by one matrix multiplier per competitor.
use_when: A conditional mean has a covariance Jacobian and the weights vary over a region too large to enumerate.
kind: bound
field: Gaussian mixtures and matrix inequalities
status: proved
checked: Codex verified the weighted matrix sum, recentering, spectral clipping and exclusion of a mode in the annulus.
source: https://arxiv.org/pdf/2612.40592#page=6 Proposition 2.1, Eqs. (6)–(12), §§2.2–2.4 and Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** Let a random vector \(X\) take values \(v_0=0,v_1,\ldots,v_m\in\mathbb R^p\) with probabilities \(t_i\) satisfying \(t_i\le A_i t_0\) for \(i>0\), \(A_i\ge0\). If for \(b>0\) some \(c\in\mathbb R^p,\ \Lambda_i\succeq0\) satisfy
\[
 cc^T+\sum_{i>0}A_i\Lambda_i\preceq bI,\qquad
 (v_i-c)(v_i-c)^T\preceq bI+\Lambda_i\quad(i>0),
\]
then \(V=\operatorname{Cov} X\preceq bI\). Also with \(W=\sum_{i>0} A_i v_i v_i^T\),
\(\operatorname{tr}V\le\sum_l\min\{b,\lambda_l(W)\}\).
All outer products involving \(c\) can be moved into block matrix inequalities by Schur complements.

## Why it works

**CHECKED.** Weight the first constraint by \(t_0\) and each other one by \(t_i\). The leftover term \(\sum(t_i-A_it_0)\Lambda_i\) is negative semidefinite. Subtract \((EX-c)(EX-c)^T\) from the resulting second moment. Separately \(V\preceq W\) by the raw moment about zero. Test both bounds on each eigenvector of \(W\) and sum. This gives a trace bound without claiming a matrix minimum.

For a finite Gaussian mixture with common nonsingular covariance, whiten to identity, translate a chosen mean to zero and let \(\pi_i>0\) be weights. On a radius \(r\) ball use \(A_i=(\pi_i/\pi_0)\exp(-|v_i|^2/2+r|v_i|)\). Differentiating the posterior mean gives \(V\), hence \(b<1\) gives contraction there. The trace matters separately. At a mode \(y=EX\), \(V\preceq I\). If zero is nearest, \(w=|y|^2\le\operatorname{tr}V\le\nu\). Conditioning on the label being zero gives \(t_0 w\le1-t_0\), so \((\nu+w)(1+w)\ge D^2w\) for minimum competitor distance \(D\). For \(0<r\le1\le\nu\) and \(D^2>\nu+1+r^2+\nu/r^2\), the quadratic is negative at both \(r^2,\nu\) and between. Thus \(w<r^2\).

## Limits

The trace estimate for excluding modes needs odds valid at candidate modes, e.g. at radius \(\sqrt{\min(p,m)}\), not merely \(r\). Contraction alone does not give a self-map. The full existence certificate in Theorem 2.2 adds conditions. No likelihood fitting or numerical optimization was replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. For a slab split boundary responses into a common component and competitors. Bound the odds under the reflected measure and trace the covariance in the basis of their weighted Gram operator. Reject any estimate charging a fixed allowance in each ultraviolet direction. A tensor product of weak channels can have vanishing largest eigenvalue and order-one trace. A separate bridge to purity and Wilson-specific odds are needed.
