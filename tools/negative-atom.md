---
name: Defeating a family of infrared certificates with one signed atom
does: A feasible moment vector represented by a capped density and a negative atom excludes all normalized separating weights at once.
use_when: An optimizer varies both a test polynomial and a pointwise majorant over fixed moment constraints.
kind: counterexample
field: Mathematical physics
status: proved
checked: Codex checked the sign argument and derived a separate finite power trace test by hand.
source: https://doi.org/10.5281/zenodo.25647056 §7, Proposition 3, pp. 22–23.
found: 2026-12-26
---

## Statement

PROVED (algebraic step). Let \(C\) be a relaxation of moment vectors and \(\Gamma_i\) a finite family of real integrable tests on a measure space with measure \(\nu\), with specified values at \(Q\). Suppose some \(y\in C\) satisfies
\[
 y_i=L\Gamma_i(Q)+\int\Gamma_i\phi\,d\nu,\qquad L<0,\quad 0\le\phi\le U_y .
\]
Assume all products used are integrable. Then for every \(w=\sum a_i\Gamma_i\) with \(w(Q)=1\), and every cap \(f_y\ge U_y\),
\(\sum a_i y_i-\int w_+ f_y\,d\nu\le L\).
No lower certificate valid on all of \(C\) can make this objective positive by varying \(w\) or the cap.

## Why it works

CHECKED. Substitution gives \(L+\int(w\phi-w_+ f_y)\). On \(w<0\) the density is nonnegative, elsewhere it is capped. The same witness defeats an entire continuum of tests, including caps chosen in response to the moments.

## Limits

The vector need only pass the listed relaxation. It need not come from a state with positive spectral measure. The XXZ paper uses specified trial energy bounds at \(0.9,0.99\) and finite Fourier shells. I did not replay those rational feasibility checks. A larger set of tests may detect the fictitious atom.

CHECKED here, a related obstruction with **positive** integer spectral weights. For any fixed \(m\ge1\), let \(n=m+1,\ D\ge1\) an integer and \(s=2^{-1/D}\). Build two positive semidefinite diagonal transfer matrices, each with a single eigenvalue 1. Distribute \(js/n\) with multiplicity \(\binom nj\), \(0\le j\le n\), to matrix A when \(n-j\) is even and B otherwise. The difference of the traces of the \(k\)th powers vanishes for \(0\le k\le m\), since the \(n\)th finite difference annihilates degree \(k\) (at zero power count dimension). This adapts the library's hidden-moment construction to traces. Both spectra have nonnegative moments of every order and positive semidefinite Hankel matrices.

For \(T=A,B\) define \(\delta_D(T)=2\log\operatorname{Tr} T^D-\log\operatorname{Tr} T^{2D}\). All levels other than \(1,s\) are at most \(m/(m+1)\), with fixed total multiplicity at fixed \(m\). Only A has \(s\), and \(s^D=1/2\). Thus \(\delta_D(A)\to\log(9/5)\) and \(\delta_D(B)\to0\). For example \(m=2\) gives A with three copies of \(s/3\) and one \(s\), B with one zero and three copies of \(2s/3\), in addition to their common vacuum. This is a failure of identification from fixed short traces, even with a simple vacuum. It neither constructs Wilson matrices nor rules out bounds exploiting the particular values of Wilson traces, growing moment orders, or extra identities.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, fixed short traces alone can conceal a large doubling defect, as above. ARGUED, open for a specific Wilson relaxation. Insert an atom near the top of its normalized transfer spectrum, compensate on the other levels and check every loop equation and reflection matrix. One violated row rejects that witness.
- XXZ order near isotropy (2026-12-26) — PROVED obstruction in the source subject to its reported certificate checks. No physical absence of order follows.
