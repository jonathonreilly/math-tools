---
name: A single projection error for a tree of transfer tests
does: Certify an entire doubling bound from finite projected splits by charging the output resolution only at the leaves.
use_when: A fixed low-dimensional endpoint space is available but paying its omitted trace at every split would diverge.
kind: decay-and-gaps
field: Transfer operators and matrix analysis
status: conditional
checked: CHECKED by Codex, hand derivation here and Lean kernel checks of the ratio inequality, tree sum and scalar pass with analytic hypotheses in work/Mesh.lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-dyadic-triangular-Hilbert-form-October-5-2026/dyadic-triangular-hilbert.pdf §§2–4, Gram midpoint method, inspiration only. New application here, with the row law of LIBRARY label-purity.
found: 2026-12-26
---

## Statement

**CHECKED by hand · Conditional test derived here.** Let \(K(x,y)>0\) be a real Hilbert–Schmidt kernel on two probability spaces, with \(0<\|K\|_{HS}<\infty\). Define
\[
 d\mu(x)=\|K(x,\cdot)\|_2^2\,dx/\|K\|_{HS}^2,\quad
 v_x=K(x,\cdot)/\|K(x,\cdot)\|_2,\quad A=E_\mu v_xv_x^*,\quad q=\operatorname{tr}A^2 .
\]
Partition the input and output into finitely many cells. Assume that changing either coordinate within its cell, with the other held fixed, changes \(\log K\) by at most \(a\) on input and \(b\) on output, almost everywhere. Let \(P\) be the orthogonal projection onto functions constant on output cells with respect to \(dy\).

Arrange the \(N\) positive-mass input cells in any order along \([0,1]\) with lengths given by \(\mu\). Given \(x\), choose a uniform point in its cell interval, using independent randomness. Reveal \(h\) binary digits. For a prefix \(c\) of probability \(p_c\), set \(B_c=E[v_xv_x^*\mid c]\) and \(C_c=P B_c P\). Its two children have compressed matrices \(C_c\pm U_c\). Define
\[
 S_P=\sum_{|c|<h}p_c\,\frac32
 \sum_{i,j}\frac{|(U_c)_{ij}|^2}{\sqrt{\lambda_i(C_c)}+\sqrt{\lambda_j(C_c)}} ,
\]
using an eigenbasis on the positive support. Then
\[
 \boxed{\quad S_P/2\le 1-\operatorname{tr}A^{3/2}
 \le \tfrac23 S_P+(N-1)2^{-h}+\tanh^2 a+\tfrac32\tanh^2(b/2).\quad}
\]
For \(a,b\le1/256,\ N2^{-h}\le1/65536\), the single condition \(S_P\le1/2400\) implies \(-\log q\le1/1500\). Conversely any nonnegative partial sum exceeding \(1/750\) rejects this individual log budget.

## Why it works

**CHECKED** With \(\Phi(C)=\operatorname{tr}C^{3/2}\), the mean child gain lies between \(1/2\) and \(2/3\) times the displayed node cost by the midpoint argument of [split-purity](split-purity.md). The lower bound follows from compression of the full costs there. For the upper bound use \(\Phi(A)\ge\Phi(PAP)\) by eigenvalue monotonicity under compression. Telescope **only the compressed matrices**. At a leaf,
\[
 1-\Phi(C_c)\le 1-\operatorname{tr}B_c^2+\tfrac32\operatorname{tr}((I-P)B_c).
\]
Indeed the ordered eigenvalues decrease under compression by the min-max principle. On \([0,1]\) the \(3/2\)-power has slope at most \(3/2\) and dominates the square. The last trace averages to \(\operatorname{tr}((I-P)A)\) once, independently of depth. This is the difference from paying for a discarded spectral tail at each node.

For \(0<m\le R\le M\) on a probability space, \(E R^2\le(m+M)ER-mM\) by multiplying the two one-sided bounds. Completing the square gives
\[
 (ER)^2/E R^2\ge4mM/(m+M)^2 .
\]
On leaves contained within one input cell use \(R=K(x,y)/K(x',y)\) under the normalized squared row at \(x'\), with \(m=e^{-a},M=e^a\). The left side is squared row overlap. Average over two independent conditional inputs to get \(\operatorname{tr} B_c^2\ge1-\tanh^2 a\). At most \(N-1\) leaves straddle an interval boundary. For each fixed input and output cell use \(R=K(x,\cdot)\) under normalized cell measure, with essential maximum divided by minimum at most \(e^b\). This bounds the fraction of squared row norm lost to constant approximation by \(\tanh^2(b/2)\). Sum over cells and average over inputs.

Use \(\tanh t\le t\) for \(t\ge0\). The upper bound is at most \(1/3600+19/524288<1/3002\) under the numerical conditions. Now \(1-q\le 2(1-\Phi(A))\) by Cauchy, and \(-\log q\le (1-q)/q\). For rejection use \(1-\Phi(A)\le1-q\le-\log q\).

## Limits

**CHECKED** [Lean source](../work/Mesh.lean) and [successful log](../work/mesh-final.log) check the scalar ratio bound, the weighted tree summation and threshold implication with explicit leaf, branch and purity premises. The spectral, integration, logarithm and lattice steps are hand arguments. The paper supplies the Gram technique. The library's label-purity gives the squared projector variance identity. Neither source asserts this test.

This is a reduction to finite matrices whose entries still require integrals of the slab kernel. Large depth alone is manageable in this identity, while the number and size of the matrices can be enormous. Tiny compressed costs without the leaf and resolution hypotheses do not certify anything. Directly estimating the projected root may be easier when the full matrix is already accessible.

## Tried on

- **CHECKED by hand** Yang–Mills, Wilson SU(2) (2026-12-26) · For an even time period \(D\ge4\) and spatial sides \(D\) or \(2D\), use the ordinary positive half-slab kernel with Haar integration over the interior and temporal links, and half spatial action at each end. Use plaquette log weight \(\beta\,\mathrm{Re\,tr}(U_p)/2\) up to constants, with \(\beta>0\). Gluing two copies gives the short torus, four give the double, so the defect is \(-\log q\). With \(E_s\) spatial links on one slice, each end link meets four half-weight spatial plaquettes and one full temporal plaquette in the slab. In unit quaternion distance, scalar part is 1-Lipschitz and multiplication on either side and inversion are isometries. Telescoping link changes gives a bound \(3\beta E_s w\) on each log variation when corresponding end links differ by at most \(w\). Pointwise two-sided ratios survive integration. Partition each link by cubes of side at most \(w/2\) in four real coordinates with \(w\le1/(768\beta E_s)\). Use product cells at both ends. This supplies \(a,b\le1/256\) without any continuum approximation. Take \(h\ge\lceil\log_2(65536N)\rceil\). Only nodes straddling cell boundaries can have nonzero cost, since the added uniform bits inside one cell contain no further row information.
- **ARGUED** Open Wilson estimate (2026-12-26) · First order input cells by a binned adjoint loop on a fixed physical scale, then refine lexicographically. One may test a few nodes first with a further compression. Reject the equal allocation if a rigorous lower sum exceeds \(1/750\). For success one needs the **entire** sum at most \(1/2400\) on each of the four shapes, uniformly on the required meshes. The mesh size above controls error only. This estimate for the sum is unproved. The argument to this point works for U(1) as well, so any gap mechanism must enter in the estimate of the visible costs. Odd periods need another construction.
