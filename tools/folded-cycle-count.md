---
name: Long-cycle detection by half the exterior traces
does: Reduce an irreducibility count in an odd Frobenius family of even degree to signed incidences below half degree.
use_when: Discriminant parity is fixed and small divisors can be counted by low-dimensional geometry.
kind: counting
field: Finite fields
status: proved
checked: CHECKED by hand the folding identity via differentiation at unity and the signed pair subtraction. No surface point counts replayed.
source: https://hexagonmath.org/2612.09448v1 §6 Lemmas 11–12, Thm 13 pp. 7–9 and §7 pp. 10–13
found: 2026-12-29
---

## Statement

PROVED. For an odd permutation \(g\) of \(2p\) letters, let \(e_j\) sum the signs of its restrictions to all invariant \(j\)-subsets, including \(e_0=1\). Then
\[
 p\,{\bf1}_{g\text{ a single cycle}}=\sum_{j=0}^{p-1}(-1)^j(p-j)e_j .
\]
For a squarefree monic polynomial over an odd finite field with nonsquare discriminant, take \(g\) to be Frobenius and \(e_j\) the sum of quadratic characters of discriminants of its monic degree-\(j\) divisors. Here \(2p\) is the degree. The cycle identity itself needs no primality of \(p\).

## Why it works

CHECKED. \(D(u)=\prod_{\rm cycles}(1-u^{|c|})=\sum_j(-1)^j e_j u^j\). Its negative derivative at one is \(2p\) for one cycle and zero otherwise. Complementation gives \(e_{2p-j}=-e_j\). Pair the differentiated terms. CITED Pellet–Stickelberger gives the discriminant sign.

PROVED application. When \(p\) is the odd characteristic, take \(t^{2p}+\beta t^{p+1}+\alpha t^p+\delta\), \(\beta\ne0\), fixed \(\delta\) with \(-\delta\) nonsquare. The roots correspond to intersections of \(y=x^p+\delta x^{-p}\) with \(y=-\beta x-\alpha\). A stable pair contributes positively for two rational points and negatively for a conjugate pair. Exclude horizontal pairs with \(xy=\delta^{1/p}\). CHECKED. With \(s\) square roots of that product, subtract \((q-1-s)/2\) rational and \((q+1-s)/2\) conjugate pairs from their respective totals. The signed sum is \(2-q\). At \(p=3\) nothing higher is needed.

## Limits

Mixed parity must be separated first. For characteristic five the cubic and quartic corrections require extra geometry. The paper uses ranks of cohomology and exact initial traces, which are outside this check. No fixed-field growing-degree asymptotic follows.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use seen. The term Wilson here refers to primes. A positive transfer spectrum has no analogous permutation-parity restriction.
