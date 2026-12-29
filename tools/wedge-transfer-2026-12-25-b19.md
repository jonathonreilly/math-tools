---
name: Antisymmetric transfer across changing state spaces
does: Control two-response determinants by rank-one approximations or direct exterior-square bounds relative to a changing reference scale.
use_when: State spaces change with scale and an unknown leading factor obstructs comparison of normalized responses.
kind: decay-and-gaps
field: Annular percolation and spin-system transfer
status: proved
checked: CHECKED the Hilbert-space product, normalization and multiplicity obstruction by hand (assistant). Earlier library checks of Banach and finite examples were not replayed.
source: https://mathpreprints.org/WZXBR.CCGJF/v2.pdf §3.1, (3.3)–(3.4) and Lemma 3.2, p. 15. Earlier Banach version at https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/voronoi-pivotal-amplitude.pdf §§6–7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/build/sections/05-transfer.tex#L922
found: 2026-12-26
---

## Statement

**Hilbert spaces with changing scales.** PROVED in the shell argument. Suppose centered conditional expectation from one side to the other factors as $T=T_J\cdots T_1$ between real $L^2$ spaces. Let $d_j>0$, $0<q<1$, $\|\wedge^2T_j\|\le qd_j^2$ and $\prod d_j\le C d$. For two inputs $f_i$ and two outputs $h_k$,
$$|\det[\langle Tf_i,h_k\rangle]_{i,k=1}^2|\le C^2q^J d^2\prod_{i=1}^2\|f_i\|\|h_i\|.$$
With $J\ge\log_M(R/r)-b$ for $M>1$, replace $q^J$ by $q^{-b}(r/R)^{\log_M(1/q)}$.

**Earlier Banach version.** **PROVED.** Let \(M_j:B_j\to B_{j+1}\), \(j=0,\ldots,N-1\), be bounded maps of Banach spaces with \(M_j=P_j+E_j\), \(\operatorname{rank}P_j\le1,\ \|P_j\|\le A L^{-\lambda},\ \|E_j\|\le B L^{-\lambda-\delta}\), fixed \(L>1,\delta>0\). Put \(T=M_{N-1}\cdots M_0\). For \(u,v\in B_0\),
\[
 \|Tu\otimes Tv-Tv\otimes Tu\|_\pi
 \le2\|u\|\|v\|\left[(2AB+B^2 L^{-\delta})L^{-2\lambda-\delta}\right]^N.
\]
Here \(\|z\|_\pi=\inf\sum_i\|x_i\|\|y_i\|\) over decompositions \(z=\sum_i x_i\otimes y_i\). Applying any two bounded output tests costs their norm product. If constants are uniform as \(L\) increases, choose it once so the bound gains \(L^{-\nu N}\) beyond \(L^{-2\lambda N}\) for \(0<\nu<\delta\).

## Why it works

**Hilbert spaces with changing scales.** CHECKED. In normalized exterior products the determinant is the pairing of two wedges. Their norms are bounded by the products of the factor norms. The operator on wedges respects composition and has norm equal to the top singular-value product for compact maps. PROVED in the paper with $q=1/2$, $d_j$ the square root of a ratio of field scales. Its mesh step adds one lattice spacing between shells. For fixed inner radius the number of factors is bounded and the scale jumps tend to one before the small-radius limit.

**Earlier Banach version.** **CHECKED.** The whole antisymmetric subspace is preserved by \(M_j^{\otimes2}\). On it \(P_j^{\otimes2}=0\), even if its range rotates from step to step. Each mixed tensor has norm at most the product on the projective completion. Only the initial wedge costs the factor two. Testing against \(\ell\otimes\ell'\) gives \(\ell(Tu)\ell'(Tv)-\ell(Tv)\ell'(Tu)\). One can therefore subtract normalized observations **before** approximating any denominator.

**PROVED** in the Voronoi paper for screened signed zero-mass connection states. With four transmitted strands only one difference of the two possible inner caps remains. Separate end factors are summed over first reduction scales at both ends. Extra products added to complete the rank-one sum need bounds from six surviving arms, even where the two end experiments could overlap. Mesh convergence is used at a fixed large ratio, then iterated.

## Limits

**Hilbert spaces with changing scales.** This uses a separate one-shell saving. Centering removes the constant signal. The source's dimension-specific mechanism for the one-shell bound was not checked here.

**Earlier Banach version.** I did not verify uniformity over arbitrary output seams or the discrete-to-continuum passage. Failed screens are excluded from the product theorem. Norm decay prices bounded tests. Summing many coordinates or dividing by small responses requires more information.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open only after changing to the **uncentered** transfer map and controlling multiplicity. For a positive compact contraction $A$ with top eigenvalue one, $\|\wedge^2 A\|$ sees the second eigenvalue. The spectrum $1,r,\ldots,r$ with $N$ copies of $0<r<1$ gives the same norm for every $N$ but trace $1+Nr$. Failed as a stand-alone trace criterion. See [the combined test](one-cube-trace.md).
- **CHECKED · Yang–Mills (2026-12-22), failed for operator norm alone.** \(A=\operatorname{diag}(1,1/m,\ldots,1/m)\) with \(m\) small entries has exterior-square operator norm \(1/m\) but \(\operatorname{Tr} A^2/(\operatorname{Tr} A)^2=(1+1/m)/4\). **ARGUED · Open.** Use the exact antisymmetric trace or a positive-time trace bound before the contraction. The earlier library scan used a four-axis test.
- **ARGUED · Arm amplitudes on other planar lattices (2026-12-22), untested.** Test whether the leading signed state remains one-dimensional when continuous rotations are lost.
