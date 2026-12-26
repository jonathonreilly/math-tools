---
name: Countability of limits from bounded discrepancy
does: Forces a countable set of asymptotic values even when the divisorial tests move with the index.
use_when: Uniform ideal approximations have error bounded by discrepancy divided by precision.
kind: rigidity
field: Birational geometry
status: proved
checked: Reader checked the finite-chart stabilization, uniqueness of the limiting number and countable angle argument. The multiplier-ideal and phase theorems were not rederived.
source: §3, limiting changes and common index https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-and-Mori-fibre-spaces-for-generalized-log-canonical-Q-pairs-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-and-Mori-fibre-spaces-for-generalized-log-canonical-Q-pairs-September-24-2026/build/sections/02-global.tex#L160-L343)
found: 2026-12-26
---

## Statement

PROVED · On a fixed smooth integral complex projective \(X\), let \(A_X(u)\) be log discrepancy, normalized homogeneously for positive integral multiples \(u\) of prime-divisor orders over \(X\). Let \(E_i\) be real functions on these tests. Suppose for each integer \(s\ge1\) there are a nonzero coherent ideal \(J_s\) and \(i(s)\) such that for every \(i\ge i(s)\) and every such \(u\)
\[
u(J_s)\le s E_i(u)\le u(J_s)+A_X(u).
\]
Then all finite limits \(E_{i_a}(u_a)\) with \(i_a\to\infty\) and \(\sup_a A_X(u_a)<\infty\) belong to one countable set. The discrepancy bound may vary by sequence.

## Why it works

PROVED · Descend \(X,J_s\) to one countable algebraically closed subfield \(K\). CITED · Positivity of log canonical thresholds bounds the integral values of each fixed rational function over \(K\), applied separately to zeros and poles. Diagonal extraction yields eventual values and a limiting valuation on \(K(X)\).

CHECKED · If nontrivial and centered in codimension at least two, repeatedly blow up the center on its smooth generic chart. Each step adds at least one to the relative Jacobian value by integrality. After \(N\) steps use one affine chart around the new center with principal Jacobian. Finitely many generators of that chart eventually have nonnegative values for \(u_a\), also over the complex numbers since constants have value zero. The Jacobian equation has stabilized value at least \(N\), contradicting bounded discrepancy if \(N\) is large. Thus the limit is trivial or a positive integral multiple of a divisorial order over \(K\). There are countably many. Each fixes every eventual \(u_a(J_s)\) by finite generation, hence at most one limit by the squeeze.

## Limits

CHECKED · Countable coordinates alone permit uncountably many sequences. The Jacobian cost is essential here. If every circle angle could be realized modulo one by such a limit after some positive integer multiplication, the circle would be a countable union of finite inverse images of individual points. This excludes the unbounded-index scenario only with a separate bounded-discrepancy realization theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no current realization. A countable observable algebra does not force countably many spectral values. Even the moments of a point mass vary continuously with its location. A discrete cost for every further refinement is missing.
