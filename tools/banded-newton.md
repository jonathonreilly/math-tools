---
name: Exact Newton expansion on spectral bands
does: Expands a spectral cutoff past a banded multiplier in finitely many commutators with controlled coefficients.
use_when: The generator has integer levels and multiplication shifts a level by at most a fixed degree.
kind: algebraic
field: Gaussian harmonic analysis
status: proved
checked: Codex verified both spectral blocks and the derivative recurrence
source: https://hexagonmath.org/2612.05853v1 §4.2, Lemma 4.4, equations (10)–(11), pp. 12–13
found: 2026-12-22
---

## Statement

PROVED · Let \(L\) be diagonal on an orthogonal sum of levels indexed by nonnegative integers, with eigenvalue the index. On finite level sums suppose \(E_r F E_i=0\) for \(|r-i|>m\) and \(F\) preserves the domain. Enumerate \([-m,m]\cap\mathbb Z\) by \(\beta_0=0,\ldots,\beta_{2m}\). For a real \(C^{2m}\) function \(\chi\) on \(\mathbb R\) with bounded derivatives through that order put \(c_k(z)=\chi[z+\beta_0,\ldots,z+\beta_k]\) (divided differences). Then
\[
 \chi(L)F=\sum_{k=0}^{2m}\left[\prod_{v<k}(\operatorname{ad}_L-\beta_v)F\right]c_k(L),\qquad
 \|c_k\|_\infty\le\|\chi^{(k)}\|_\infty/k!.
\]

## Why it works

CHECKED · In block \(ri\), the commutator acts as \(r-i\), so the sum interpolates at an actual node. The mean value theorem bounds coefficients. For \(L=x\cdot\nabla-\Delta\), multiplication by a real degree-\(m\) polynomial \(P\) is banded by degree and adjointness. For \(B_{j,l}q=\langle\nabla^jL^lP,\nabla^jq\rangle\), the product rule and \([L,\partial_i]=-\partial_i\) give
\((\operatorname{ad}_L-\beta)B_{j,l}=B_{j,l+1}-2B_{j+1,l}-(2j+\beta)B_{j,l}\).

## Limits

Finite propagation of *level shifts* is essential. The expansion alone does not bound unbounded commutators or sum the term count. I did not check the source's high-order derivative bounds.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open as a cutoff device. On SU(2) link representations use integer level \(2j\) per link, summed over links. A fundamental plaquette shifts this total by at most four by the tensor product rule. Test first whether repeated commutators with the full plaquette sum are bounded on local gauge-invariant data uniformly in volume. Applying the identity directly to an exponential Wilson weight fails finite bandwidth.
