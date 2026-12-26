---
name: A vertical frequency test for complete monotonicity
does: Exclude a positive Laplace representation by finding one persistent frequency after reciprocal change of variable.
use_when: A saddle expansion is accessible at complex inverse time while high real derivatives are poorly conditioned.
kind: counterexample
field: Harmonic analysis and information theory
status: proved
checked: CHECKED by Codex on the low and high frequency costs and the separated three-atom frequencies
source: https://hexagonmath.org/2612.08289v1 §6, necessary condition and distinct frequencies
found: 2026-12-26
---

## Statement

PROVED. Let \(d>0,\ 0\le J(t)\le d/t\) on \(t>0\) and \(V(w)=d/w-J(1/w)/w^2\) for \(w>0\). If \(J\) is completely monotone, \(V\) extends holomorphically to \(\Re w>0\) and for **each fixed** \(c,a>0\),
\[
 \int_T^{2T} V(c+i\eta)e^{ia\eta}\,d\eta=O_{c,a,d}(\sqrt T).
\]
Thus an absolutely summable expansion \(V(c+i\eta)=\sum_j b_j e^{-ia_j\eta}+o(1)\) with a nonzero grouped coefficient at a positive frequency rules it out.

## Why it works

CITED Bernstein representation \(J(t)=\int e^{-ts}d\mu(s)\) with \(\mu\ge0\) gives \(\mu[0,s]\le eds\). For \(w=c+i\eta\) the oscillatory phase is \(a\eta+s\eta/(c^2+\eta^2)\). The amplitude \(w^{-2}e^{-sc/|w|^2}\) and its total variation cost \(O_c(T^{-2}(1+s/T^2)e^{-cs/(5T^2)})\). Below \(s=aT^2/2\) the first derivative is monotone and at least \(a/2\) for large \(T\). Above that split the second derivative is bounded below by a positive constant times \(s/T^3\). Use the two van der Corput bounds, then integrate in \(s\).

## Limits

CHECKED. The low part costs \(O(T^{-2}T^2)\), the high one \(O(T^{-3/2}T^2)\). The isolated Fourier coefficient survives division by \(T\) by dominated convergence. Zero frequency is excluded. In the three-atom calculation with gaps \(a,b>0\), surviving integer pairs \(i,j\ge0,\ i+j\ge2\) have \(\sigma=jb-ia\in[-a/2,b/2]\). Equal values of \(ia^2+jb^2-\sigma^2\) force
\(a(i-i')(a+\sigma+\sigma')+b(j-j')(b-\sigma-\sigma')=0\).
Interior coefficients are positive, so distinct pairs would differ in \(\sigma\) by at least \(a+b\), impossible. At an endpoint both \(\sigma\)'s agree. I checked separation, not the full contour expansion generating these frequencies.

## Tried on

- Heat-flow derivative sign conjectures (2026-12-26) — Look for a surviving saddle after grouping equal frequencies. The source uses this for three collinear atoms.
- Yang–Mills — Positivity of a Euclidean spectral measure is compatible with support at arbitrarily small energies. This is a consistency check only.
