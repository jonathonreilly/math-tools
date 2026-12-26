---
name: Antisymmetric transfer across changing state spaces
does: A rank-one approximation on each block contracts every two-response determinant without identifying a common leading vector.
use_when: State spaces change with scale and an unknown leading factor obstructs comparison of normalized responses.
kind: decay-and-gaps
field: Annular percolation transfer
status: proved
checked: Codex, tensor norm by hand, rank-one cancellation, finite wedge trace, multiplicity counterexample and trace bounds in Lean (Checks.lean)
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/voronoi-pivotal-amplitude.pdf §§6–7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/build/sections/05-transfer.tex#L922
found: 2026-12-22
---

## Statement

**PROVED.** Let \(M_j:B_j\to B_{j+1}\), \(j=0,\ldots,N-1\), be bounded maps of Banach spaces with \(M_j=P_j+E_j\), \(\operatorname{rank}P_j\le1,\ \|P_j\|\le A L^{-\lambda},\ \|E_j\|\le B L^{-\lambda-\delta}\), fixed \(L>1,\delta>0\). Put \(T=M_{N-1}\cdots M_0\). For \(u,v\in B_0\),
\[
 \|Tu\otimes Tv-Tv\otimes Tu\|_\pi
 \le2\|u\|\|v\|\left[(2AB+B^2 L^{-\delta})L^{-2\lambda-\delta}\right]^N.
\]
Here \(\|z\|_\pi=\inf\sum_i\|x_i\|\|y_i\|\) over decompositions \(z=\sum_i x_i\otimes y_i\). Applying any two bounded output tests costs their norm product. If constants are uniform as \(L\) increases, choose it once so the bound gains \(L^{-\nu N}\) beyond \(L^{-2\lambda N}\) for \(0<\nu<\delta\).

## Why it works

**CHECKED.** The whole antisymmetric subspace is preserved by \(M_j^{\otimes2}\). On it \(P_j^{\otimes2}=0\), even if its range rotates from step to step. Each mixed tensor has norm at most the product on the projective completion. Only the initial wedge costs the factor two. Testing against \(\ell\otimes\ell'\) gives \(\ell(Tu)\ell'(Tv)-\ell(Tv)\ell'(Tu)\). One can therefore subtract normalized observations **before** approximating any denominator.

**PROVED** in the paper for screened signed zero-mass connection states. With four transmitted strands only one difference of the two possible inner caps remains. Separate end factors are summed over first reduction scales at both ends. Extra products added to complete the rank-one sum need bounds from six surviving arms, even where the two end experiments could overlap. Mesh convergence is used at a fixed large ratio, then iterated.

## Limits

I did not verify uniformity over arbitrary output seams or the discrete-to-continuum passage. Failed screens are excluded from the product theorem. Norm decay prices bounded tests. Summing many coordinates or dividing by small responses requires more information.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for operator norm alone.** \(A=\operatorname{diag}(1,1/m,\ldots,1/m)\) with \(m\) small entries has exterior-square operator norm \(1/m\) but \(\operatorname{Tr} A^2/(\operatorname{Tr} A)^2=(1+1/m)/4\). **ARGUED · Open.** Use the exact antisymmetric trace or a positive-time trace bound before the contraction. See the four-axis test in coverage.
- **ARGUED · Arm amplitudes on other planar lattices (2026-12-22), untested.** Test whether the leading signed state remains one-dimensional when continuous rotations are lost.
