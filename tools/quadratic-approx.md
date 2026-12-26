---
name: Quadratic approximation paving by clipping the transferred moment
does: Turn a high-moment paving on the centralizing corner and a small diagonal effect on its complement into quadratic norm paving of strong approximants.
use_when: A large-compression theorem controls a full moment just before its last spectral cut.
kind: local-to-global
field: Operator algebras
status: conditional
checked: Codex checked the assembly and relative normalization by hand. The stronger combined conclusion is conditional on two paper inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §§1, 7.2–7.4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §§1, 2.2, 8, proof for a faithful central state immediately before the spectral cut
found: 2026-12-22
---

## Statement

**ARGUED — consequence of both manuscripts.** For any maximal abelian unital self-adjoint subalgebra \(A\subset M\subset B(H)\) of a complex von Neumann algebra, \(x=x^*\in M,\ 0<\varepsilon<1\), finite \(F\subset H,\ \delta>0\), one can use
\[
 r=\lceil400000000\,\varepsilon^{-2}\rceil+\lceil4/\varepsilon\rceil+1
\]
orthogonal projections \(P=(p_i)\subset A\) summing to 1 (zeros allowed) and find \(y=y^*\in M,\ a=a^*\in A\) with
\[
 \|y\|\le3\|x\|,\quad\|(y-x)\xi\|<\delta\ (\xi\in F),\quad
 \|a\|\le\|y\|,\qquad \|S_P(y)-a\|\le\varepsilon\|y\|,\quad
 S_P(z)=\sum p_i z p_i .
\]
No expectation on the full inclusion is assumed. The first manuscript states a sixth-power bound in this generality and a quadratic corollary for expected inclusions. The second states a quadratic bound for compression of the original operator. The displayed combination uses extra information *inside* the second proof.

## Why it works

**PROVED** inputs. On a corner with a faithful normal state \(\phi\) centralizing its diagonal, the second paper's §8 argument, for any self-adjoint contraction \(z\), gives model moments with
\(\limsup_n\Phi(Z_n^{2k})\le(3\varepsilon/4)^{2k}\)
for each fixed \(k\), with \(r_0=\lceil400000000\varepsilon^{-2}\rceil\) colors. Its finite-symbol approximation and fixed-moment transfer realize an actual partition with
\[
 \phi\big((S_P(z)-E_Az)^{2k}\big)<(3\varepsilon/4)^{2k}+\eta
\]
for arbitrary \(\eta>0\). Indeed choose the model index, then approximate by cylinders, transfer the averaged moment and select a realization. \(E_A\) here is the state-preserving expectation on that corner. On a corner with no nonzero centralizing normal positive functional use [cyclic effects](cyclic-effects.md), proved in the first manuscript.

**CHECKED** assembly by hand. Normalize \(\|x\|=1\), with the zero case immediate. Include in the tests a unit vector with \(\|x\xi_0\|>1-\varepsilon/32\). Let \(p\in A\) be the join of supports of all diagonal-centralizing normal positive functionals. These supports are in \(A\) by unitary invariance and maximal abelianness. Finite sums give their finite joins. Choose one such support \(e\le p\) making \(g=p-e\) arbitrarily small on all tests by normality (allow \(e=0\)). Then \(e\) carries the required faithful state and \(h=1-p\) admits no such nonzero functional since it would extend by compression.

On \(e\) put \(z=exe,\ d=E_Az,\ Z=S_P(z)-d\). Clip \(Z\) to \([-7\varepsilon/8,7\varepsilon/8]\) and set \(w=Z-\operatorname{clip}(Z)\). It is block diagonal, \(\|w\|\le2\), and
\[
 \phi(w^2)\le4\big[(6/7)^{2k}+\eta(8/(7\varepsilon))^{2k}\big].
\]
Choose \(k\) first and then \(\eta\). Thus \(w\) can be arbitrarily small on the tests. Indeed on a bounded positive ball, small faithful state value implies small value for each fixed normal positive functional by weak-star compactness and faithfulness. Replace \(z\) by \(z-w\). Its pinching differs from \(d\) by at most \(7\varepsilon/8\).

On \(g\) replace \(gxg\) by zero. On \(h\) use \(s(hxh)s\) with \(m=\lceil4/\varepsilon\rceil\) and arbitrary strong accuracy. Keep **all off-corner terms** of \(x\) to form \(y\). The correction is block diagonal of norm at most 2. Demand test errors also below \(\varepsilon/32\), so \(\|y\|>1-\varepsilon/16\). Give the three corners disjoint partitions, using just \(g\) on the middle corner. Pinching now kills all cross terms and the counts add. Extend \(d\) by zero and clip it to norm \(\|y\|\). Since \(\|d\|\le1\), this costs at most \(\varepsilon/16\). The total is at most \(15\varepsilon/16\le\varepsilon\|y\|\). Scale back, adjusting the strong tolerance by \(\|x\|\).

## Limits

This deduction depends on the high-moment construction and the small-diagonal lemma. I did not verify the entire measured coloring and nontracial transfer chain. A small arbitrary compression of \(Z\) alone need not allow this clipping argument. It matters that \(w\) commutes with the partition projections. No norm paving of the original operator is inferred.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed as a direct trace argument.** Strong approximation can omit an arbitrarily large high-rank tail. Projections onto moving coordinate intervals \([n,2n]\) converge strongly to zero while their traces grow. This is precisely the loss that a Wilson pressure estimate cannot afford.
- **ARGUED — Popa–Vaes quantitative approximation paving (2026-12-22), worked subject to the inputs above.** A check of the transfer step should target whether the moment is available before the spectral cut with the number of colors fixed. The last paragraph of §8's central-state proof supplies this order.
