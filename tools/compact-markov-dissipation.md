---
name: From compact smoothing to strict Markov dissipation
does: Bound the number of almost undamped orthogonal inputs and exclude norm preservation for data with infinitely many values.
use_when: An integrated regularity estimate is available but a direct lower bound on energy loss is missing.
kind: decay-and-gaps
field: Random transport
status: proved
checked: Codex by hand, Bessel bound, an alternate Jensen equality argument and order of limits
source: https://arxiv.org/pdf/2612.40727v1, Lemma 3.12, Prop. 6.1, proof of Thm. 2.9, Thm. 6.3, pp. 23–24 and 55–58
found: 2026-12-26
---

## Statement

PROVED. Let H be a separable Hilbert space, V compactly embedded in H, S_s random linear contractions jointly measurable on each vector for 0≤s≤T, T>0. Suppose expected squared norm is nonincreasing in s and
$$\mathbb E\int_0^T\|S_s f\|_V^2\,ds\le B_T\|f\|_H^2.$$
For a rank-r orthogonal projection Π, finite orthonormal e_j and probability weights a_j,
$$\sum_j a_j\mathbb E\|S_T e_j\|^2\le r\max_j a_j+
(B_T/T)\|I-\Pi\|_{V\to H}^2.$$
On the real mean-zero L² space of a flat torus with normalized volume, assume the maps extend to positive unital contractions on all L², simultaneously almost surely. Then every fixed continuous nonconstant datum loses norm almost surely at T. If final expected squared norm is invariant under translating the input, there is δ>0 with expected squared norm ≤(1−δ) times initial squared norm on the entire mean-zero space.

## Why it works

CHECKED. Bound the final energy by its time average. Apply Bessel to S_s* on a basis of the projected space. The low part costs r max a_j and the high part costs the embedding error squared times B_T/T. For a fixed bounded real f with norm equality the nonnegative conditional variance S_T(f²)−(S_T f)² integrates to zero, since contractivity and S_T1=1 imply S_T*1=1. Positivity on squares gives pointwise Cauchy–Schwarz and then S_T(fg)=(S_T f)(S_T g) for bounded g. Hence every polynomial in f preserves norm. A continuous nonconstant f has infinite essential range. Orthonormalize its centered powers and apply the display with equal weights. The probability of equality is at most r/m plus the tail. Let m grow first, then shrink the tail by compactness.

PROVED. Translation averaging diagonalizes the expected quadratic form in Fourier modes. Each nonconstant mode loses strictly, and only finitely many can retain more than half by the rank bound. Take the minimum loss on that finite set.

## Limits

The event is for each fixed datum. Infinite essential range matters. A finite partition projection preserves its indicators. The theorem supplies no uniform δ across a changing family. I did not reprove the paper's rough-flow smoothing theorem.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open. Apply to the ground-state transform of a positive transfer kernel. A mode concentrating on two values bypasses amplification by powers. The [signed sweep](trace-tent-sweep.md) instead tests cuts and pays for disjoint functions with a short-period trace. The [compression test](compressed-trace.md) uses periodic cuts of a specified mass. Even a successful finite-box norm bound would leave the trace and physical limit to prove.
