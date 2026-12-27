---
name: Removing pole cancellations by taking differences on dense returns
does: Determine poles from a sparse set of Taylor coefficients by separating torsion ratios and counting Fourier zeros.
use_when: The comparison has isolated poles with real residues and available Taylor degrees omit whole congruence classes.
kind: rigidity
field: Complex analysis and exponential sums
status: proved
checked: Codex checked the positive-density intersection, induction, phase grouping and arc threshold by hand. The isogeny implication is not checked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L24066-L24208 (Synthetic IV, §49, sampled degrees and recovery theorem)
found: 2026-12-27
---

## Statement

**PROVED** in the paper for differences of logarithmic derivatives. **CHECKED** meromorphic form. Let \(Q\) be meromorphic on \(|z|<R\), \(0<R\le\infty\), with at most simple poles, real residues and all poles in \(\Re z\le1/2\). Define \(c_n=[z^{n-1}]Q/n\) in its Laurent series at zero for \(n\ge1\). On positive integers \(J\), suppose \(\limsup_{n\to\infty,n\in J}|c_n|^{1/n}\le1/R\). Upper Banach density is the limsup as interval length tends to infinity of the largest occupied fraction over all translates. For each \(m\ge1\) let \(A_m\) consist of the classes whose intersection with \(J\) has positive upper Banach density. Put \(\beta=\inf_m |A_m\cup(-A_m)|/m\).

If \(\beta>1/2\), then \(Q\) has no poles in
\[
 (2\sin(\pi(\beta-1/2)))^{-1}< |z| <R .
\]
Replace the inner radius by zero when all poles have \(\Re z\le0\) or \(\beta=1\). For rational residues one may use the union of all unit multiples of \(A_m\) instead of just the two signs.

## Why it works

**CHECKED.** On a pole-free circle of radius \(t<R\), Cauchy's formula after subtracting principal parts bounds the sum \(\sum_{0<|\lambda|<t}d_\lambda(t/\lambda)^n\) on the sampled indices, with \(d_\lambda\) the residues. Group ratios that are roots of unity and take \(m\) divisible by all their orders. In each occupied class this is a bounded exponential sum on a positive-density set, with distinct bases of modulus \(>1\) having no torsion ratios.

A set of positive upper Banach density overlaps a positive translate in positive upper Banach density. Otherwise many fixed translates occupy disjoint positive proportions along the same witnessing intervals, impossible. On this intersection subtract \(u^h\) times the sum from its shift by \(h\), killing just the term with base \(u\). Induction eliminates all coefficients. Thus each torsion group gives a Fourier polynomial vanishing on \(A_m\), also on negatives by reality and on unit multiples for rational coefficients.

At radius \(\rho\) beyond the threshold the allowed angles occupy an arc shorter than \(2\pi\beta\), since the width is \(\pi+2\arcsin(1/(2\rho))\). In the left half-plane use a semicircle. For \(\beta=1\) any finite group fits a proper arc. Rotate the exponents to get degree \(<m\beta\) and at least \(m\beta\) roots. This excludes a nonzero group.

## Limits

The central pole is invisible. At \(\beta=1/2\) opposite imaginary poles of equal residue cancel in odd degrees. **CITED** The paper's arithmetic use imports the global pole half-plane from earlier sections of IV, with the sharper half-plane available from general BSD. No companion is needed for the difference argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open as a diagnostic.** For real signed spectral differences sampled at many time powers, test first whether the relevant modes are isolated poles and the sample set has the required residue classes. An infinite subset of cutoffs can have zero upper Banach density. Continuous spectral weight reaching threshold evades this finite pole test.
- **ARGUED · Inverse resonance problems, untested.** Before claiming recovery from partial moments, test equal-radius phase aliases.
