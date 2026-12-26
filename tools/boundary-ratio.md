---
name: Boundary separation by a vanishing degree ratio
does: Forces each boundary component into or away from the support of an effective nef adjoint cycle.
use_when: A nef class has numerical dimension one and is positive on every curve through a very general point.
kind: rigidity
field: Birational geometry
status: proved
checked: Reader checked the intersection expansion, integrality threshold and component argument. The quantitative bend-and-break input was not reproved.
source: §3, boundary separation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-numerical-dimension-one-for-threefolds-in-positive-characteristic-October-5-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-numerical-dimension-one-for-threefolds-in-positive-characteristic-October-5-2026/build/sections/boundary.tex#L11-L76)
found: 2026-12-26
---

## Statement

PROVED · Let \(X\) be a normal \(\mathbb Q\)-factorial projective threefold over an uncountable algebraically closed field. Let \(B\ge0\) be rational and \(N\ne0\) effective nef Cartier, \(N\sim_{\mathbb Q}a(K_X+B)\) for \(a>0\) rational. Assume \(\nu(N)=1\) and nef dimension three, meaning that no \(N\)-null curve passes through a very general point. For each ample Cartier \(H\), \(BNH=0\). For each prime \(T\) in \(B\), \(N|_T\equiv0\) and either \(T\subset\operatorname{Supp}N\) or \(T\cap\operatorname{Supp}N=\varnothing\).

## Why it works

CHECKED · If \(BNH>0\), then \(K_XNH<0\) since \(N^2H=0\). Intersect very ample multiples of \(H\) and \(H+lN\). For the general curve \(C\) the two multiples cancel in
\[
4NC/(-K_XC)=4NH^2/(-K_XH^2-lK_XHN)<1
\]
for large fixed \(l\). The second cut misses the finite intersection of the first with the singular locus. The incidence of such pairs covers an open set, so choose a very general point there.

CITED · Jovinelly–Lehmann–Riedl, Thm 1.1 as used here, gives a rational curve through that point of \(N\)-degree at most the left side. CHECKED · Nonnegative integral degree forces zero. Now \(NHT=0\) termwise. Pull back to a surface resolution and apply Hodge index to the nef restriction orthogonal to the big pullback of \(H\). If \(T\) is outside the list of components, any intersection with \(N\) would give an effective nonempty Cartier divisor on \(T\) of positive ample degree.

## Limits

ARGUED · Numerical equivalence suffices for the ratio. Effectivity of the particular representative matters for the last support statement. With a rational test class, clear a fixed denominator before using the strict threshold.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Positive transfer energies lack an integral degree scale. Attributing a uniform smallest positive energy to them assumes the very separation at issue.
- Higher-dimensional abundance (2026-12-26) · ARGUED, untested. Look for a moving smooth-locus curve cut by one growing nef factor and fixed ample factors, with the corresponding bend-and-break constant.
