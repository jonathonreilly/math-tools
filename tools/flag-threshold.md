---
name: Encoding ordered vanishing constraints by one threshold
does: Replaces varying bases and divisors by a closed flag incidence and one fixed resolution.
use_when: A minimization rewards simultaneous large normalized orders of basis elements and the basis can degenerate.
kind: local-to-global
field: Birational geometry
status: proved
checked: Reader checked the minimum over ideals, the direction of the threshold inequality and the limiting argument. Semicontinuity of thresholds in families is an input.
source: §4, closed realizability and attainment https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/Fujitas-freeness-conjecture-September-23-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fujitas-freeness-conjecture-September-23-2026/build/sections/minimization.tex#L404-L540)
found: 2026-12-26
---

## Statement

PROVED · On a positive-dimensional smooth connected complex projective variety \(X\), take \(V=H^0(X,mL)\ne0\) for an ample line bundle \(L\), \(m>0\). Let \(\alpha_1\ge\cdots\ge\alpha_N\ge0\) be rational, \(N=\dim V\). The pairs \((z,U_\bullet)\in X\times\operatorname{Flag}(V)\) admitting a divisorial order \(v\) with center **containing** \(z\) and an adapted basis \(s_i\) with \(v(s_i)\ge\alpha_i A_X(v)\) form a closed set. Here \(A_X\) is log discrepancy. Its projection to \(X\) is closed.

## Why it works

CHECKED · Let \(\mathfrak b_i\) be the base ideal of the \(i\)-plane \(U_i\). Its order is the minimum on the first \(i\) vectors. The decreasing list makes the conditions equivalent for one or every adapted basis. Take a common positive integer \(M\) with \(M/\alpha_i\) integral for positive entries. Then
\[
\mathfrak a=\sum_{\alpha_i>0}\mathfrak b_i^{M/\alpha_i},\qquad
v(\mathfrak a)\ge M A_X(v)
\]
encodes all inequalities. Thus existence is \(\operatorname{lct}_z(\mathfrak a)\le1/M\). An all-zero list is automatic. CITED · Log resolution computes that threshold, semicontinuity applies to the universal families of generators and the flag variety is proper.

PROVED · At a fixed \(z\), approach a positive limiting profile from below by nested rational lists. Intersect the closed nonempty flag loci, fix an adapted basis once, and resolve just its divisors. Retraction preserves their orders and weakly lowers discrepancy. Normalize to discrepancy one and take a limit in one of finitely many closed weight simplices. Zero weights enlarge the center, preserving containment. This yields a real monomial test dominating the limit profile.

## Limits

ARGUED · Real limiting weights need not define a prime divisor. This handles attainment after separate bounds on scale and orders. It supplies no such bounds itself.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A finite-dimensional flag may compactify a fixed truncation. It gives no common finite resolution as the number of lattice degrees of freedom increases.
- Fujita very ampleness (2026-12-26) · ARGUED, untested. Try a flag constrained at a length-two scheme. First check whether one divisorial order still detects failure to separate two distinct points.
