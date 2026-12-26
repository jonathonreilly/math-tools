---
name: Identifying two filtrations by a common lowering operator
does: Recovers both filtrations including extensions from a single commutator and graded Lefschetz data.
use_when: Two gradings admit the same raising operator and a candidate lowering correspondence.
kind: rigidity
field: Hodge theory and representation theory
status: proved
checked: Reader checked the string coefficients, the sign of the double commutator and the passage from graded actions to actual eigenspaces. The geometric comparison is not certified.
source: §2, common lowering and tensor cancellation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/build/sections/02-lefschetz.tex#L178-L310) | §8, flag integral and operator https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/build/sections/08-commutator.tex#L155-L298)
found: 2026-12-26
---

## Statement

PROVED · Let \(H\) be finite dimensional in characteristic zero with finite increasing exhaustive separated integer filtrations \(F,G\). For both \(A=F,G\), suppose \(eA_k\subset A_{k+2}\), \(fA_k\subset A_{k-2}\), and on \(\operatorname{gr}^A\) the induced \(E\) satisfies \(E^i:\operatorname{gr}_{r-i}\simeq\operatorname{gr}_{r+i}\) for all \(i\ge0\), with the same integer \(r\). If \([[f,e],e]=-2e\) using \([u,v]=uv-vu\), then
\[
F_k=G_k=\bigoplus_{j\le k}\ker([e,f]-(j-r)I).
\]
If both filtrations respect an extra grading and \(e,f\) have opposite degrees there, this is degreewise.

## Why it works

CHECKED · On a primitive string \(E^jv\) of length \(\ell+1\) beginning in grade \(r-\ell\), set \(F_0E^jv=j(\ell-j+1)E^{j-1}v\) with zero first value. Then \([E,F_0]\) acts by \(2j-\ell\). CITED · Finite-dimensional \(\mathfrak{sl}_2\) theory on endomorphisms makes \((\operatorname{ad}E)^2\) injective from weight \(-2\) to weight \(2\). The double commutator therefore identifies the induced \(f\) with \(F_0\).

PROVED · On the original space \(h=[e,f]\) preserves either filtration and \(h-(k-r)I\) sends its \(k\)-th step down one. Multiply those factors over the finite grade range. Their product kills \(H\) and has simple roots. In particular a nonzero eigenvector first enters at the grade forced by its eigenvalue.

CHECKED · For construction, if \(N\) is a degree-zero derivation and \(e=m_a\) multiplication by an even class, then \([[N^2,m_a],m_a]=2m_{N(a)^2}\) by Leibniz. There is no need to kill \(N^2(a)\). The source sandwiches this square between intertwining maps. A flag integral and integration over a curve give a known nonzero scalar multiple of \(e\), allowing rescaling.

## Limits

CHECKED · Matching dimensions and a common raiser alone leave freedom. On a two-step string \(ev=w,ew=0\), any line spanned by \(v+cw\) can be the bottom step. The lowering operator must work on both filtrations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no spectral estimate. A strictly positive transfer operator cannot raise a bounded finite grading by two since such a raiser is nilpotent. This criterion could compare finite filtrations on composite fields only after a different raiser is constructed.
- Wild P=W (2026-12-26) · ARGUED, untested. First test a common Lefschetz center and whether the same residue translation respects both lower shifts.
