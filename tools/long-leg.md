---
name: Differentiating a decay rate by cancelling the longer leg
does: Recovers derivatives of the mass and prefactor from a three-point insertion with one improved decay bound.
use_when: Differentiating a leading exponential would also differentiate an uncontrolled remainder, especially near the insertion endpoints.
kind: decay-and-gaps
field: Statistical mechanics and spectral theory
status: proved
checked: Codex checked the differential identity, both boundary integrals and uniform derivative passage. No check of imported Ising shell isolation inputs or the sign theorem.
source: https://doi.org/10.5281/zenodo.25649128 §7, Lemma 7.1 and (7.1)–(7.3), pp. 11–13
found: 2026-12-26
---

## Statement

**PROVED** in §7. Use the following sufficient hypotheses on a compact parameter interval. Let \(G_u(T)>0\) be continuously differentiable in \(u\) for large \(T\), and
\[
 e^{m(u)T}G_u(T)=A(u)+O(e^{-\delta T}),\quad
 \partial_u G_u(T)=\int_0^T F_u(s,T-s)\,ds+2\int_0^\infty F_u(s,T)\,ds .
\]
Here \(m,A\) are continuous strictly positive, \(\delta>0\), and \(F\) is symmetric in its nonnegative times, continuous with two continuous time derivatives, with \(F,\partial_U F\) decaying at infinity for fixed \(V\). Uniformly for \(U\ge V\ge0\) require
\[
 |(m^2-\partial_U^2)F_u(U,V)|\le C e^{-m(U+V)-cU},\quad c>0.
\]
Let \(D=e^{m(U+V)}F\), \(d(s)=\lim_{T\to\infty}D(T,s)\), \(L=\lim_{s\to\infty}d(s)\). These limits exist, and \(m,A\) are continuously differentiable (one-sided at endpoints), with
\[
 m'=-L/A,\qquad A'=2\int_0^\infty [d(s)-L+e^{-ms}d(s)]\,ds .
\]

## Why it works

**CHECKED.** Integrate \(e^{-mt}(m^2-\partial_U^2)F(U+t,V)\) from zero to infinity to get \((\partial_U+m)F(U,V)\). Hence \(|\partial_U D|\le C'e^{-cU}\). Integrating first on rays and then, by symmetry, on the diagonal gives \(D(U,V)=d(V)+O(e^{-cU})\), \(d(V)=L+O(e^{-cV})\). Split the inner insertion at \(T/2\). The two halves give \(TL+2\int(d-L)+o(1)\) after rescaling. The exterior term gives \(2\int e^{-ms}d(s)\,ds+o(1)\). Both estimates are uniform. The derivatives of \(-\log G(T)/T\) and \(2\log G(T)-\log G(2T)\) now converge uniformly to \(-L/A\) and \(A'/A\) with the displayed numerator. Integrate in \(u\) before passing to the limit.

**PROVED** mechanism. Apply \(m^2-\Delta\) to the farther outer smear. It annihilates the lowest mass shell. Condition on both faces around the middle smear, truncate that smear at \(e^{\delta U/4}\) and pay the tail with high moments since \(V\le U\). The extra exponential absorbs spatial volume. Integrated spatial derivatives vanish. **CITED** sign information is needed separately for a strict cusp.

## Limits

A bound improving only the shorter leg need not control the residual constant. The factor two outside assumes the same insertion and endpoint fields. Uniform isolation and a nonvanishing residue are strong hypotheses.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** For coupling response the action insertion differs from a general probe. Derive its exterior integrals first. A continuum down to the lowest mass with no isolated pole kills the cancellation. This cannot bootstrap a first gap from zero.
- **ARGUED · Isolated-particle part of the Yang–Mills problem (2026-12-26), open.** Conditional use for a glueball mass derivative after isolation. No sign of that derivative follows here.
