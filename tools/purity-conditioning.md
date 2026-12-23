---
name: Purity gain by phase measurements
does: Find conditional symmetric states with small correlation in Hilbert–Schmidt norm without a dimension factor.
use_when: Several identical slots can be sacrificed and the allowed support survives taking slices.
kind: concentration
field: Quantum information and harmonic analysis
status: proved
checked: Codex checked the off-diagonal orthogonality, factor two and slot budget
source: https://hexagonmath.org/2612.05871v1 §1.3, symmetric conditioning theorem and §5.1
found: 2026-12-22
---

## Statement

PROVED. In a complex separable Hilbert space $X$, let closed $V_j\subset\operatorname{Sym}^j X$ be mapped into $V_{j-1}$ by contracting any slot against any vector. Take a density operator $\omega$ supported on $V_n$, marginals $\omega_j$, $\sigma=\omega_1$, $2\le r\le n$, $1\le T\le 1+\lfloor(n-r)/(r-1)\rfloor$ integers. For any $\epsilon>0$ a finite ensemble obtained by measuring and discarding slots leaves states $\rho$ on $V_s$, $s\ge n-(T-1)(r-1)$, with
\[
 E\rho_1=\sigma,\qquad E\max_{2\le j\le r}\|\rho_j-\rho_1\otimes\rho_{j-1}\|_{HS}^2
 \le 2(1-\mathrm{tr}\,\sigma^2)/T+\epsilon .
\]

## Why it works

CHECKED. At the worst $j$, write the defect in blocks $D_{ab}$ in an eigenbasis of the discarded marginal. Retain a finite index set capturing all but $\epsilon$ of the squared norm. With equal probabilities measure in that basis or with effects $4^{-k}zz^*$ on those $k$ indices for all vectors of fourth roots of unity. Include the complementary projection. Basis outcomes pay $\sum\|D_{aa}\|^2/p_a$ for positive eigenvalues. The distinct ordered off-diagonal characters $\bar z_a z_b$ are orthogonal, paying at least $\sum_{a\ne b}\|D_{ab}\|^2$ since retained mass is at most one. Binary signs would merge reversed pairs. Expected squared change of the first marginal equals its mean purity increase. These gains telescope up to purity one. Sample a uniform history just before one of the $T$ measurements.

## Limits

The ensemble depends on the state. Measurement size can be exponential and a trace norm upgrade can cost dimension. I did not audit the Bargmann peak application.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. Try symmetric replicated boundary vectors and check that the physically needed contractions survive conditioning. Symmetry of a density under permutations alone need not give support in the symmetric subspace. Reject if the purity test controls only a normalized replica while the missing partition factor remains free.
