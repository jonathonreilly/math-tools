---
name: Simultaneous domination by the retained marginals
does: Convert several bounds relative to external product laws into bounds using one common restriction’s own marginals.
use_when: Conditioning or taking copies changed the comparison measures and a later slice could have very small mass.
kind: comparison
field: Finite probability and Fourier analysis
status: proved
checked: CHECKED by Codex, deletion accounting, normalization, rare-slice denominator and failure without pruning
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026/Bochner-Riesz-Multipliers-in-Three-Dimensions-September-24-2026.pdf §2, simultaneous replacement and point slicing
found: 2026-12-26
---

## Statement

**PROVED** On a finite set let \(\nu\) be a subprobability of mass \(m>0\). For each of finitely many tuples \(F_l=(F_{l1},\ldots,F_{lk_l})\) of observations with \(k_l\ge1\), suppose
\[
 \nu_{F_l}\le A_l\bigotimes_j\mu_{lj}
\]
pointwise for given probability laws. Put \(q=\sum_l k_l>0\), counting repetitions. For \(0<\eta<m/q\) one can restrict \(\nu\) to a set of mass \(M\ge m-q\eta\) so its normalized law \(\rho\) satisfies simultaneously
\[
 \rho_{F_l}\le A_l M^{k_l-1}\eta^{-k_l}\bigotimes_j\rho_{F_{lj}}.
\]
If this gives \(\rho(P,B)\le A\rho_P(P)\prod_j\lambda_j(B_j)\), conditioning on any positive fiber of \(Z=f(P)\) preserves the bound with \(\rho_{P\mid Z}\) and the **pre-slice** \(\lambda_j\).

## Why it works

**CHECKED** Delete all points in a positive current marginal cell \(F_{lj}=v\) of mass below \(\eta\mu_{lj}(v)\). Recompute after each deletion. Charge each occurrence and value once. At termination every surviving reference mass is at most \(M/\eta\) times the corresponding normalized marginal. Insert these bounds and divide by \(M\) once. For the slice, both sides have the same reference mass for \(Z\) before the factor \(A\), so the small denominator cancels.

## Limits

**CHECKED** Without pruning, restrict the uniform law on an \(n\)-square to one isolated cell and the opposite \((n-1)\)-square. After normalization the isolated cell's probability divided by the product of its marginals is \(1+(n-1)^2\), despite retaining almost all mass. The result controls no arbitrary cycle of conditional copies. For \(\eta=m/(2q)\) the loss grows like \((2q/m)^{k_l}\). The neighboring library entry reference-floors controls selected conditionals against an old reference.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Open as a diagnostic. On a finite coarse partition of two boundary fields use a return-weighted law and retain a common set before fixing the winding observation on the first field. Kill the approach if a product majorant needs a cutoff-dependent constant or the discarded set carries appreciable squared transfer weight. Even a bounded comparison does not give the required small pressure.
- **ARGUED** Higher-dimensional Kakeya estimates (2026-12-26) · Test simultaneous direction and intercept comparisons before slicing on the point. Untested.
