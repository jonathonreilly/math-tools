---
name: Vertical traces in a flux tiling
does: Converts discrete p-energy into a boundary trace with an explicit modulus for interpolated values.
use_when: A flow gives strips with transverse width equal to a power of the potential drop.
kind: local-to-global
field: Nonlinear potential theory
status: proved
checked: CHECKED by Codex, counterexample to the printed increment estimate and an interpolation repair by hand
source: https://arxiv.org/pdf/2612.33420v1#page=12 (Theorem 3.3 and §§4–5, especially pp. 14–16, Lemma 4.4)
found: 2026-12-22
---

## Statement

PROVED construction in Theorem 3.3. For $1<p<\infty$ on a connected locally finite planar graph, assume removing any finite vertex set leaves exactly one component with positive $p$-capacity (infimum of edge $p$-energy of finitely supported functions equal to one at a fixed vertex). Take $h=1-g$ for the root capacity minimizer $g$ in the energy closure of finitely supported functions. The conjugate flux gives rectangles of height $l_e=|dh(e)|$ and width $l_e^{p-1}$ on a cylinder of circumference $\eta=\sum_e l_e^p$ and height one. Ignore zero tiles. Almost every vertical line follows consecutive vertices, reaching height one with only finitely many tiles below each smaller level.

CHECKED repair given such a tiling. For any $f$ with $E=\sum_e |df(e)|^p<\infty$ (unoriented edges), interpolate linearly in height on each tile between its two vertex values. Write $F_t$ for this slice on the circle with length measure. For $0\le t<t'<1$, $q=p/(p-1)$,
$$\|F_t-F_{t'}\|_1\le[\eta(t'-t)]^{1/q}E^{1/p}.$$
The slices have an $L^1$ limit as $t\uparrow1$. Lower-endpoint slices have the same limit.

## Why it works

CHECKED. The integral of $|\partial_t F|^p$ over a tile is $l_e^p|df/l_e|^p=|df|^p$. Sum and use Hölder on the actual strip. For lower-endpoint slices the error from interpolation is at most $\sum_{e\text{ crossing }t}l_e^{p-1}|df(e)|$. The full series converges by Hölder. No positive-height edge on a continuing ray ends at height one, so dominated convergence gives zero error at the limit.

## Limits

CHECKED failure of the proof estimate on p. 16 for the printed step values. Take $p=2$, a root with four children, two children per later vertex and cycles joining each positive level in circular order. Draw levels concentrically. After any finite deletion there is one infinite component with a binary subtree. Equal splitting gives a finite-energy unit flow there, hence positive capacity by Cauchy–Schwarz against finitely supported tests. The other components are finite. The root potential has $h_k=1-2^{-k}$ by current conservation. Indeed the $4\cdot2^{k-1}$ radial edges into level $k$ each carry $2^{-k}$, the total is two and energy is two. Truncating $1-h$ approximates it in energy, and summation by parts against finite tests with root value zero proves minimality. With $f$ the root indicator the two step slices at $1/2\pm\epsilon$ for $0<\epsilon<1/4$ differ by one almost everywhere. No constant times $(2\epsilon)^{1/2}$ bounds their $L^1$ difference as $\epsilon\to0$. The edge crossing the first level cannot simply be dropped. This refutes the stated intermediate estimate. The trace conclusion survives. I did not verify the uniform boundary extension in §5 or the entire tiling existence proof.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use on a four-dimensional lattice. The check applies to interpolating scale observables only if the full cost of crossed cells is included.
- Boundary identification for finite-energy p-harmonic functions (paper Remark 4.1, 2026-12-22) — open. This gives existence of traces, leaving injectivity on harmonic functions unresolved.
