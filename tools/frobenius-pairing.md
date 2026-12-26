---
name: Eliminating local constants by paired Frobenius transport
does: Replace prime-dependent rational trace values by polynomially many common analytic equations in a single small parameter.
use_when: Two labeled objects specialize together at many primes but their common trace matrix changes with the prime.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by counting ordered embeddings and comparing valuations and Taylor powers. The cohomological comparison providing the traces is not checked.
source: Arithmetic coordinates, common relations https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quaternionic-Division-Points-on-Curves-in-the-Siegel-Threefold-September-24-2026/build/sections/03-arithmetic.tex#L540-L707 | Local equations, three types https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/06-local-equations.tex#L327-L381 | Grouping and bounds https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/06-local-equations.tex#L558-L644
found: 2026-12-26
---

## Statement

PROVED in two rank-five systems. CHECKED abstract step. Let a labeled algebraic tuple \(\tau=(a,B,P,\ldots)\) lie in a field of absolute degree \(D\), \(a\ne0\), and include the field data for the coefficients of a matrix series \(Y\) and a bilinear pairing. For each selected finite embedding \(\rho\) at a rational prime \(p\), assume \(0<|\rho a|_p<1\), convergence and
\[
 \langle\rho B,Y^\rho(\rho a)\rho P\rangle=T_\rho
\]
entrywise, where \(T_\rho\) is fixed by a local isometric automorphism \(\sigma_\rho\) lifting residue Frobenius. Rational entries suffice. Group after extending embeddings with their split weights to a common normal closure. There are at most \(D^2\) ordered images of the two labeled tuples under the embedding and its conjugate, interpreted via embeddings of this closure. In each group, in common algebraic coordinates with primes denoting the second image, the equation is
\[
 \langle B,Y(a)P\rangle-\langle B',Y'(aR)P'\rangle=0,\qquad R=a'/a,\quad |R|_v=1.
\]
The pair field has degree at most \(D^2\). With nonnegative weights of total proximity \(S=\sum w_v\log |a|_v^{-1}>0\), some group retains at least \(S/D^2\).

## Why it works

Continuity lets the automorphism pass through the convergent series and fixes the unknown right side. The local identity \(a'=aR\) turns both arguments into powers of \(a\), at degree cost \(j\) in \(R\) at order \(j\). Isometry preserves the smallness and the tail bound. Count restrictions to the labeled field, never automorphisms of its full normal closure. The absolute logarithmic height obeys \(h(R)\le h(a')+h(a)=2h(a)\).

In the applications these are pairings of endomorphisms on one common reduction. Infinity and a fixed finite set of bad primes can instead use their actual matrices, grouped by embedding. On exceptional isogeny correspondences the elliptic-square paper transports the primed data to the original system to test nonidentity.

## Limits

This is elimination, not a nonidentity theorem. If the two tuples coincide, subtraction can give the zero series. Even distinct data can be linked by monodromy. [Graph interpolation](graph-interpolation.md) needs a surviving nonidentity on all relevant normalized branches, with chart equations selecting the actual branches. Unbounded local coefficient heights can consume the proximity gain.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). The common extensive factor in two Wilson volumes has no exhibited fixed-field trace realization. Equal leading asymptotics would not give the exact local equations.
- Higher-dimensional Zilber–Pink (2026-12-26, ARGUED, untested). Try two fibers with matching good reduction. Check that the same Frobenius simultaneously transports every label and that the difference survives on the diagonal correspondence.
