---
name: Deleting sign-crossing bonds at fixed means
does: Upper-bound the log interaction of two plus pins by an optimization over fields on one separating set.
use_when: A pinning ratio is hard to estimate directly but negative exponential moments on a separator are accessible.
kind: comparison
field: Ferromagnetic Ising models and relative entropy
status: proved
checked: CHECKED the signs in the fixed-mean derivative, the cut and the dual optimizer by hand. The covariance inequality is an input.
source: https://hexagonmath.org/2612.09449v1 Hübner, Appendix A.2, pp. 9–10, (15), reproducing Li, Mei and Xia, Lemmas 4.1–4.2
found: 2026-12-29
---

## Statement

PROVED in the paper using a CITED covariance theorem. On a finite graph let $\mu_J$ be the zero-field Ising probability proportional to $\exp(\sum_{xy}J_{xy}\sigma_x\sigma_y)$ with finite $J_{xy}\ge0$. Let $A,D$ prescribe all plus on disjoint vertex sets separated by a third disjoint set $S$. With $\nu=\mu_J(\cdot\mid A,D)$,
$$
 0\le\log\frac{\mu_J(A,D)}{\mu_J(A)\mu_J(D)}
 \le\sup_{h\in[0,\infty)^S}-\log \mathbb E_\nu e^{-h\cdot\sigma_S}.
$$
The field can be chosen after selecting $S$.

## Why it works

CHECKED. Define $H_J(m)$ by minimizing relative entropy to $\mu_J$ over laws with means $m$. Freeze coordinates with $|m|=1$. On the remaining cube the optimizer is a field tilt, by strict convexity and coercivity of the dual normalizer. Differentiating with $m$ fixed cancels field derivatives and gives the zero-field pair expectation minus the tilted one. CITED Ding–Song–Sun bounds the latter covariance by the former covariance for arbitrary fields. Thus $\partial_{J_{xy}}H_J(m)\ge-m_xm_y$.

Take any law $\eta\ll\nu$ with means nonpositive on $S$. Delete every edge crossing from positive means to their complement. The derivative is nonnegative on these edges. After deletion, the two sets of forced means $+1$ belong to disjoint component families. Relative entropy at these means is at least the negative log of the product of the two pin probabilities in the cut graph. Griffiths monotonicity of the spin expansion of a plus indicator bounds this below by $-\log\mu_J(A)-\log\mu_J(D)$. Initially $H_J(m)\le D(\eta\|\nu)-\log\mu_J(A,D)$. Combine.

Minimize $\mathbb E_\nu e^{-h\cdot\sigma_S}$ for $h\ge0$. The all-minus separator has positive probability, ensuring coercivity. At a minimizer the tilted means are nonpositive and vanish on positive field coordinates, so its relative entropy to $\nu$ is exactly the optimized negative log. Positive association gives the lower bound.

## Limits

Ordinary positive association alone does not justify differentiating through a sign cut. The estimate requires covariance domination for signed fields, including limits to frozen coordinates. The claim here concerns plus pins. General pins need an additional argument such as [terminal odds](terminal-odds.md).

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct transfer. First seek an observable and a source family for which the zero-source covariance dominates every signed tilt. A single positive covariance increment already defeats that derivative proof. No such SU(2) inequality is assumed here.
