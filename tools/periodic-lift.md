---
name: Periodic lifting of local scale maps
does: Exponential tails of connected generating sets control torus errors through a sequence of possibly expanding maps.
use_when: A common plane recursion can be lifted locally, but the two periodic volumes disagree on large connected terms.
kind: multiscale
field: Renormalization of lattice spin models
status: proved
checked: CHECKED by Codex — derived a weighted supremum argument and a separate sufficient bound for the scalar error. No check of the full Ising cluster expansion or Wilson input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-universality-of-bulk-Ising-correlations-under-weak-interactions-September-23-2026/build/sections/critical.tex#L296-L414 §6, periodic backgrounds | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-universality-of-bulk-Ising-correlations-under-weak-interactions-September-23-2026/build/sections/correlations.tex#L239-L268 §7, separated sources | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/blocking.tex#L620-L690 §3, large footprints and finite-volume implementation
found: 2026-12-22
---

## Statement

**PROVED, recurrence used in §6.** Let \(r_j=r_0L^j,\ L>1,\ r_0>0,\ x_j=N/r_j\ge x_*>0\). Take \(K\ge1,\ 0<\gamma<1,\ c>0,\ A\ge0\). If nonnegative discrepancies satisfy
\[
 E_0\le A e^{-cx_0},\qquad E_{j+1}\le K E_j+A\gamma^j e^{-cx_{j+1}},
\]
then for every \(0<c'<c\),
\[
 E_j\le (A/\gamma)\gamma^j e^{-c'x_j}
 \sum_{m\ge0}(K/\gamma)^m e^{-(cL^m-c')x_*}.
\]
The comparison is local in scale. A recursion valid only in a norm ball needs an induction keeping both trajectories there.

## Why it works

**PROVED.** Project a plane list by retaining short carriers and taking one anchor representative per period. Compare connected contributions before summing. If the union of carriers, protective neighborhoods and kernel tests lifts into one chart, coefficients agree exactly because the *conditional kernels* agree. An omitted term or nonlifting union spends a reserved exponential diameter weight. No equality of infinite- and finite-volume marginals is used. A fixed Lipschitz factor per later step is allowed.

**CHECKED.** Unroll at distance \(m\) from the final scale. The old exponential sees \(L^m x_j\), which beats \((K/\gamma)^m\). Alternatively \(E_j/(\gamma^j e^{-c'x_j})\) has predecessor multiplier \((K/\gamma)e^{-c'(L-1)x_j}\), at most \(1/2\) far enough from the terminal scale. Only boundedly many larger multipliers remain.

## Limits

**CHECKED.** This bounds a background norm. It does not estimate the last partition integral. If a blocking map drops constants, it need not even compare the correct partition functions. A diameter bound on the output alone misses large generating lists with small outputs.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open, priority.** Retain scalar log increments on both tori. Suppose per block they equal a common value plus errors of magnitude \(\le B e^{-cN/r_j}\), with \((N/r_j)^4\) blocks, \(N=D,2D\), through a common scale \(J\). **CHECKED** by subtraction, the accumulated error in \(16\log Z(D)-\log Z(2D)\) is at most \(32B\sum_{m\ge0}(xL^m)^4e^{-cxL^m}\), \(x=D/r_J\). This is uniform in the number of scales. Check a single blocking step with winding support and common counterterm first. Failure of uniform \(B,c\), or uncontrolled nonlocal scalar normalizations, kills this application. Even success only removes early scales. The terminal integral must distinguish the nonabelian theory from U(1).
