---
name: Recover a trace purity from its largest dyadic increment
does: Turns a uniform bound on three-period trace comparisons into a sharp small-entropy bound without knowing the leading eigenvalue.
use_when: Only ratios of partition functions at different periods can be estimated and a simple top is known qualitatively.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: CHECKED by Codex by hand. Lean 4.37.1 checked the finite pair inequality, general barrier, backward induction and rational step. The Wilson increment bound is open.
source: https://doi.org/10.5281/zenodo.25653159 §§2–4 for the endpoint motivation only. Independent adaptation here. See work/Dyadic.lean and work/Dyadic.log
found: 2026-12-26
---

## Statement

CHECKED. Let \(X\) be nonzero, positive semidefinite and trace class on a separable Hilbert space, with **simple** largest eigenvalue. No lower estimate on its separation is needed. Set
\[
 Z(t)=\mathrm{Tr}(X^t),\quad P_m=\frac{Z(2m)}{Z(m)^2},\quad
 y_m=1-P_m,\quad F(y)=\frac{y^2}{2(1-y)^2}.
\]
For \(0<c\le1/100\),
\[
 \sup_{m=1,2,4,\ldots}(P_{2m}-P_m)\le c-F(c)
 \quad\Longrightarrow\quad -\log P_1\le-\log(1-c).
\]
The constant \(c-F(c)\) is optimal over these operators. In particular a bound \(1/104\) on each increment gives \(-\log P_1\le1/100\). The hypothesis involves only \(Z(m),Z(2m),Z(4m)\), and is unchanged by scalar rescaling of \(X\).

## Why it works

CHECKED. Normalize the eigenvalues of \(X^m\) to probabilities \(p_i\). The next list is \(p_i^2/P_m\). Thus
\[
 y_m=2\sum_{i<j}p_ip_j,\qquad
 2P_m^2 y_{2m}=4\sum_{i<j}(p_ip_j)^2\le y_m^2 .
\]
Nonnegative sums pass to the limit. This recovers the squaring case of LIBRARY's sharp forward estimate in `purity-powers.md`. Here the inference goes **backwards** from an unspecified late time. Dividing the spectrum by its top, dominated convergence gives \(y_m\to0\) at each fixed operator. If \(y_{2m}\le c\), the increment cap implies \(y_m\le 2c\). On \([0,2c]\), \(y-F(y)\) is strictly increasing since \(F'(y)=y/(1-y)^3<1\). Thus
\[
 y_m-F(y_m)\le y_m-y_{2m}\le c-F(c)
\]
forces \(y_m\le c\). Induct back. For the rational version start with \(y_{2m}\le1/101\), so \(y_m\le1/101+1/104<1/50\). Then \(y_{2m}\le(2/3)y_m^2\le1/3750\), whence \(y_m\le1/104+1/3750<1/101\). Use \(-\log(1-y)\le y/(1-y)\).

CHECKED sharpness. With eigenvalues \(1,r\), \(0<r<1\), there is just one pair. Choose \(2r/(1+r)^2\) slightly above \(c\). Equality holds at every squaring, and \(y_m\) decreases. Therefore the first increment is the largest and can be made arbitrarily close to \(c-F(c)\) from above. This defeats every larger cap.

CHECKED alternative input. With \(L(t)=\log Z(t)\), convexity gives
\[
 0\le P_{2m}-P_m\le\log(P_{2m}/P_m)
 =2L(m)-3L(2m)+L(4m)
 =2\!\int_m^{2m}(t-m)L''(t)\,dt+\!\int_{2m}^{4m}(4m-t)L''(t)\,dt .
\]
Here \(L''(t)\) is the variance of log positive eigenvalues under probabilities proportional to \(\lambda_i^t\). For \(t>1\) termwise differentiation follows by absorbing log powers in any smaller positive spare exponent. At \(m=1\) use the integral remainder from \(2m\) down to \(1+\epsilon\), then monotone convergence and continuity at 1. The two integrals with \(L''(t)=1/t^2\) sum to \(\log 2\). A uniform \(t^2 L''(t)\le1/(104\log 2)\) for \(t>1\) suffices. The weighted integrals alone allow narrow peaks.

## Limits

A repeated top can keep every increment zero at purity \(1/2\). Even with a simple top, \(r\uparrow1\) makes the first arbitrarily many increments negligible at impurity close to \(1/2\). One must control the whole sequence or obtain an independent terminal certificate. Conversely if \(y_1\le c\), all increments are at most \(c\). The two budgets differ by only \(F(c)\), so this reformulation by itself offers no large gain in constants.

[Lean source](../work/2026-12-26/b20/Dyadic.lean) and successful log cover ordered-ring inequalities on finite lists and sequences satisfying the displayed recurrence, including a polynomial proof of the backward step. Spectral limits, logs, optimality and the physical identification are hand arguments.

## Tried on

- Yang–Mills (2026-12-26), CHECKED reduction, open estimate. Use the tensor product of the four positive \(D\)-step transfers with multiplicities \(8,4,2,1\) as in [coverage](../coverage/2026-12-26.md). Control the weighted sum of the four integrated variances at each common dyadic time. Test the first two aspect ratios and any independently detected near-degenerate sector. A single increment above the cap kills the sufficient test. Massless controls must defeat some premise when the pressure goal fails. No uniform estimate for SU(2) is supplied.
- Low-temperature quantum spin systems (2026-12-26), ARGUED, untested. A finite-volume heat-capacity bound at all lower temperatures could control ground-state concentration without knowing the ground energy. A tunneling doublet gives the first obstruction.
