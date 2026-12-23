---
name: Polynomial compression of matrix moments
does: Replace an even Schatten moment by a deterministic compression norm.
use_when: Random matrix entries are linear coordinates and polynomial support can be grouped by visited vertices.
kind: bound
field: Random matrices
status: proved
checked: Dec 18 scan checked the common-sign obstruction
source: 2612.28522v1 [Rafał Meller, Theorem 1.1 and section 4, especially Lemma 4.2 and (19)](https://arxiv.org/html/2612.28522v1) [2026-12-18 L240–246](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L240-L246)
found: 2026-12-18
---

## Statement

For a real symmetric $d$-matrix $H$ affine in random variables with finite $2m+2$ moments, compress multiplication by $H$ on vector $L^2$ to polynomials of degree at most $m$, giving $K$. Then $E\mathrm{Tr}H^{2m}=\sum_v\|K^m e_v\|^2\le d\|K\|^{2m}$. Rectangular matrices use symmetric off-diagonal dilation.

## Why it works

No power through $m$ leaves the compression. For independent centered entries normalized by $E|X|=1$ with $\|X\|_{2p}\le\kappa\|X\|_p$, multiplying by independent $1+\cos\theta$ permits Chebyshev extraction and tensorized degree estimates. Group new vertices by their unique predecessor.

## Limits

Dependence preserves the identity but breaks product estimates. A common fair sign in every entry gives norm $n$ for an $n$-square.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Condition on the field and isolate independent report coins. Keep the conditional mean separately.
