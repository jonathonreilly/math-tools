---
name: Transfer purity from binary Gram splits
does: Bracket a log trace defect by nonnegative conditional Hessian costs and an explicit unresolved remainder.
use_when: A slab admits nested measurements on one endpoint and one needs a test that can reject a bad family before resolving every channel.
kind: decay-and-gaps
field: Transfer operators and matrix analysis
status: conditional
checked: CHECKED by Codex, hand derivation below and Lean 4.37.1 kernel for tree summation and scalar thresholds in work/Checks.lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-dyadic-triangular-Hilbert-form-October-5-2026/dyadic-triangular-hilbert.pdf §§2 and 4, inspiration only · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §3, Gram convexity only. The transfer test and examples are derived here.
found: 2026-12-26
---

## Statement

**CHECKED by hand · New conditional test.** Let \(A\) be the mean of random rank-one orthogonal projections \(vv^*\) for unit vectors in a separable Hilbert space. Let a finite binary observation tree split each internal event into two equiprobable children, using extra randomization if needed. At each node \(a\) of probability \(p_a\), set \(A_a=E[vv^*\mid a]\). Its children have matrices \(A_a\pm U_a\). Define
\[
 S=\sum_{\rm internal}p_a b_{A_a}(U_a),\qquad
 R=\sum_{\rm leaves}p_a(1-\Phi(A_a)),\quad q=\operatorname{tr} A^2 ,
\]
where \(\Phi(B)=\operatorname{tr}B^{3/2}\) and in a positive eigenbasis
\(b_B(U)=\tfrac32\sum_{i,j}|U_{ij}|^2/(\sqrt{\lambda_i}+\sqrt{\lambda_j})\).
Then
\[
 \boxed{S/2+R\le x:=1-\Phi(A)\le 2S/3+R,\qquad x\le1-q\le2x.}
\]
In particular \(3002(2S+3R)\le3\) suffices for \(-\log q\le1/1500\). Any certified lower sum \(Z\le S\) with \(750Z>1\) rules out that **individual** budget. Nonnegative lower tests may use any subset of nodes, and any orthogonal block compressions at each node, compressing both \(A_a\) and \(U_a\).

For a nonzero Hilbert–Schmidt matrix or integral kernel \(K\), sample a row with density proportional to its squared norm and take its normalized adjoint as \(v\), ignoring zero rows. Then \(A=K^*K/\|K\|_{HS}^2\). For \(K=T^{D/2}\) with positive transfer \(T\), \(-\log q=2\log\operatorname{tr} T^D-\log\operatorname{tr}T^{2D}\). Even periods give literal half slabs. An odd period needs the spectral power or a separate comparison.

## Why it works

**CHECKED** In finite dimension use [triangle-hessian](triangle-hessian.md) with \(B=A_a,U=U_a\). For \(0\le t<1\), \(B\pm tU\ge(1-t)B\) on the same support. Joint convexity and inverse order give
\[
 b_B(U)\le \tfrac12\{b_{B+tU}(U)+b_{B-tU}(U)\}
 \le(1-t)^{-1/2}b_B(U).
\]
Integrate against \(1-t\). The middle integral is the mean child energy minus parent energy, by the second-order integral remainder and continuity. The outer integrals yield \(1/2,2/3\). Sum with node probabilities. At the root \(q\le\Phi(A)\) termwise and \(\Phi(A)^2\le q\) by Cauchy–Schwarz and trace one. Use \(1-q\le-\log q\le(1-q)/q\).

The variational formula for \(b\) on finite-rank Hermitian test matrices extends to trace class by diagonalizing \(B\) and taking finite corners. Restrict tests to block-diagonal matrices. For a block projection \(P\), \(P\sqrt B P\le\sqrt{PBP}\) on its range by squaring the compression and using square-root monotonicity. This proves the lower test, even if \(P\) does not commute with \(B\). For the infinite-dimensional midpoint bounds, compress onto the first \(m\) eigenvectors of the parent. The cost sums increase to the stated series. Positive trace-class corners converge in trace norm and their square roots in operator norm by continuous functional calculus, so the three \(\Phi\) values converge. This argument also gives finiteness.

For an upper test using a **spectral** truncation, write \(U=B^{1/2}CB^{1/2}\) with \(C\) a Hermitian contraction on the support. Indeed \(-B\le U\le B\) gives a bounded form on the range of \(B^{1/2}\) by polarization and the Hermitian numerical radius. The omitted cost is at most \(3\sum_{j>m}\lambda_j\), since each omitted pair can be charged twice to a tail index \(j\), and \(\lambda_i/(\sqrt{\lambda_i}+\sqrt{\lambda_j})\le1\), \(\sum_i|C_{ij}|^2\le1\). At a leaf any unit trial vector \(w\) gives \(1-\Phi(B)\le1-\langle w,Bw\rangle^{3/2}\).

## Limits

**ARGUED** This is a diagnostic and a conditional sufficient bound. Summing the spectral tail at every depth can still diverge. For an increasing sequence of finite measurements a vanishing residual needs proof. Small compressed costs alone are inconclusive. For example \(K=\left(\begin{smallmatrix}3&1\\1&3\end{smallmatrix}\right)\) gives \(q=17/25\). Splitting by row makes \(U\) purely off-diagonal in the sum/difference basis. Two separate one-dimensional compressions both give zero.

**CHECKED** [Lean source](../work/Checks.lean) and [log](../work/lean.log) check the abstract finite tree with the two local inequalities as hypotheses, the scalar pass and rejection implications, the axis budget and some integer arithmetic. [Additional arithmetic](../work/Arithmetic.lean) and its [log](../work/arithmetic.log) check the toy moment expansion and rejection comparison. These checks do not formalize the matrix analysis, logarithm inequality, gauge models or any Wilson premise. See [mesh-hessian](mesh-hessian.md) for a fixed output projection that costs only one tail error for the entire tree.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Open. Double axes sequentially at the same coupling, with the other sides held at their current lengths. The four log defects have weights \(8,4,2,1\), so four passes give \(1/100\). Begin with balanced random bits of normalized bounded Wilson-loop characters on a fixed physical grid. For an observable \(f\) centered under the current row law and \(|f|\le c\), choose plus with probability \((1+f/c)/2\). Then \(U=E[fvv^*\mid a]/c\). Test a two-channel compression before adding depth. A rejection rules out equal allocation on this shape, not the total bound. To reject the total use the weighted sum of certified lower bounds. To prove it, one still needs all omitted modes, leaves, and uniformity along the chosen cutoffs.
- **CHECKED by hand** SU(2) toy test (2026-12-26) · Use Haar measure and \(f(g)=(\operatorname{tr}g)^2-1\). Its range is \([-1,3]\) and its first three moments are \(0,1,1\), by integrating \(f=1+2\cos(2\theta)\) against \(2\sin^2\theta\,d\theta/\pi\) on \([0,\pi]\). The positive kernel \(K(g,h)=1+f(g)f(h)/\sqrt{10}\) has nonzero eigenvalues \(1,1/\sqrt{10}\). Thus \(q=101/121\). Splitting by sign of the fundamental trace gives \(U=0\) by central symmetry. The row sampling density relative to Haar is \((10+f^2)/11\), hence the row mean of \(f\) is \(1/11\). The uncentered contrast \(f/3\) would give unequal children.
- **CHECKED** Center the bit under the actual row law by taking \((f-1/11)/3\), which lies in \([-1,1]\). On the one-dimensional \(f\) block \(B=1/11\) and \(U=(1-1/11)/33=10/363\). Its cost is \((3/4)\sqrt{11}(10/363)^2>1/750\), already rejecting the individual budget. With \(f=\sqrt2\cos(2\theta)\) and uniform U(1) angle, the third moment vanishes and the same centered diagonal test is zero although \(q\) is unchanged. This distinguishes a cubic response and shows why the off-diagonal and residual tests matter. Neither kernel is a Wilson slab.
