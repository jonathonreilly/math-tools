---
name: Logarithmic taper below a boundary atom
does: Construct a finite-mean law whose entropy production after a constant-row-sum channel is negligible relative to its first atom.
use_when: A rare boundary event earns a gain but a diffuse trial distribution loses on the same scale.
kind: bound
field: Information theory
status: proved
checked: Codex verified the general second-moment version, symmetrization, hyperbolic inequality and integral by hand. Optical generating function not independently derived.
source: https://arxiv.org/pdf/2612.37471v1 Appendix F.1, (F1)–(F4), PDF pp. 19–20
found: 2026-12-29
---

## Statement

PROVED · Appendix F estimate, abstracting its channel hypotheses. Let \(P_{ba}\ge0\), \(a,b\in\mathbb N_0\), have columns summing to one and rows summing to \(1/d\), \(d>0\). Let \(K=dP^TP\). Suppose \(\sum_j K_{ja}(j-a)^2\le C(a+1)\) for every \(a\). For \(L>0\) put
\[
u_a=\log(1+L/(a+1)),\quad A=u_0,\quad Z=\sum_a u_a^4,\quad p_a=u_a^4/Z.
\]
Then \(p\) has finite mean, \(p_a/p_0\to1\) for fixed \(a\) as \(L\to\infty\), and for Shannon entropy in nats
\[
0\le H(Pp)-H(p)-\log d\le 16C\,p_0\left(\frac1{3A}+\frac3{2A^2}\right).
\]
The paper has second moment \((2a+1)\nu+2\nu^2\), so \(C=2(\nu+\nu^2)\) works.

## Why it works

CHECKED · For \(q=Pp\), the deficit is the divergence of joint laws \(P_{ba}p_a\) and \(dP_{ba}q_b\). Jensen with row weights \(dP_{bj}\), then symmetry of \(K\), bounds it by
\(\frac12\sum_{aj}K_{ja}(p_a-p_j)(\log p_a-\log p_j)\).
The cross term is finite since \(p_a=O_L((a+1)^{-4})\), \(-\log p_j=O_L(1+\log(j+1))\) and \(Kp\) has finite mean.

For \(j\ge a,\ y=(j+1)/(a+1)\), \(u_a-u_j\le\log y,\ u_a/u_j\le y\) by concavity. The product of differences is at most \(16u_a^2 y\log^2(y)/Z\). Since \(2\sinh(\log(y)/2)\ge\log y\), replace \(y\log^2 y\) by \((y-1)^2\). Sum the second moments. The remaining decreasing sum \(\sum_a u_a^2/(a+1)\) is at most \(A^2+\int_0^A t^2/(1-e^{-t})\,dt\le A^3/3+3A^2/2\). Divide by \(Z\).

## Limits

The gain relative to \(p_0\) is logarithmic. Row normalization, a linear second moment and the counting measure matter. Pointwise convergence of low-index ratios alone gives no bound. The law has no uniform mean bound as \(L\to\infty\).

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Failed for the SU(2) fundamental tensor walk. The incoming sum is 1/4 at dimension one and varies with dimension. [With dimension weights](spin-entropy.md) a reciprocal-weight bound forces a positive cost per first atom even for the full Poisson mixture. Translating this into pressure control remains open.
- ARGUED · Two-way capacity of noisy bosonic channels (2026-12-29) — test whether a coherent gain proportional to a low-number event beats this deficit before choosing a finite cutoff.
