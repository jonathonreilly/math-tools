---
name: Recovering the cost of a missing orientation from a flipped return
does: A two-by-two Gram matrix on each boundary fiber and the observed squared-amplitude law bracket the full trace defect.
use_when: A gauge-invariant boundary description fixes all scalar and pair traces of chosen generators but leaves their common handedness unresolved.
kind: decay-and-gaps
field: Transfer operators and SU(2) invariants
status: conditional
checked: CHECKED by Codex by hand with scalar identities and two exact tests in Lean 4.37.1, Wilson input open
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/caps.tex#L128-L275 (§ on spanning, inspiration only) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Campana-Peternell-conjecture-in-dimension-six-September-25-2026/build/sections/05-arithmetic.tex#L146-L213 (§ on product witnesses, inspiration only)
found: 2026-12-26
---

## Statement

**CHECKED, local derivation.** The manuscripts motivate testing whether the proposed boundary probes span and retaining products until the final projection. They do not state this result. Related library entries are `perron-labels`, `cycle-recovery` and `folded-purity`. This test uses the return to the opposite member of a fiber. The flip need not commute with the transfer.

Let $M(x,y)$ be a real entrywise nonnegative two-by-two matrix kernel on two standard probability spaces, acting between their $L^2$ spaces with two components and counting measure on the components. Suppose $\int\|M(x,y)\|_F^2\,dx\,dy=1$. Define
$$
 B(x,y)=\|M(x,y)\|_F,\quad m(A)=1-\operatorname{Tr}((AA^*)^2),\quad
 S_x=\int M(x,y)M(x,y)^\top dy,\quad
 T_y=\int M(x,y)^\top M(x,y)\,dx.
$$
Set $l=\int\lambda_{\min}(S_x)\,dx$, $r=\int\lambda_{\min}(T_y)\,dy$. Each is between zero and $1/2$. Then
$$
 \boxed{\max\{m(B),2l(1-l),2r(1-r)\}\le m(M)\le4m(B)+6(l+r).}
$$
For $S_x=\left(\begin{smallmatrix}a&c\\c&b\end{smallmatrix}\right)$ use
$$
 \lambda_{\min}=\tfrac12(a+b-\sqrt{(a-b)^2+4c^2}).
$$
Here $a,b$ are ordinary returns and $c$ is return to the other member of the same fiber. The integrals defining the Gram matrices specify the diagonal even for measurable kernels. No division by a rare cell probability occurs.

## Why it works

**CHECKED.** Write $e(A)=1-\|A\|_{\rm op}^2$, the optimal squared error of an unnormalized rank-one fit for a unit Hilbert–Schmidt kernel. For squared singular values summing to one, $e\le m\le2e$. In the four-cycle expansion of the trace, bound the trace of each product of four blocks by the product of their Frobenius norms. Hence $m(B)\le m(M)$.

Project each output fiber onto a line. The least mean squared loss is $l$, by diagonalizing $S_x$. The leading left singular vector of $M$ chooses one possible line at each $x$ and its global projection retains $1-e(M)$ mass. Hence $l\le e(M)$, and likewise $r\le e(M)$. If $e(M)\le1/2$, concentrating the remaining squared singular values into one gives $m(M)\ge2e(M)(1-e(M))$. Otherwise $m(M)\ge e(M)>1/2$. This proves both lower tests.

Take nonnegative unit top eigenvectors $u_x,v_y$ of $S_x,T_y$. They exist by the nonnegative entries, with a measurable choice by the explicit two-by-two formula and a fixed coordinate at ties. Set $D(x,y)=u_x^\top M(x,y)v_y$. Then $0\le D\le B$. The left and right projections commute on the space of kernels, so
$$
 \int(B^2-D^2)\le l+r .
$$
In adapted bases this just counts the lower right squared entry twice on the right. Take a nonnegative best scalar rank-one approximation $F$ to $B$ from its leading singular vectors. The lift $F(x,y)u_xv_y^\top$ still has global rank one, since each line depends only on its own endpoint. Expanding the cost of this fit gives a nonnegative remainder
$$
 2(B-F)^2+3(B^2-D^2)-\|M-Fu_xv_y^\top\|_F^2
 =(F-2B+D)^2+4D(B-D)\ge0 .
$$
Integrate to obtain $e(M)\le2e(B)+3(l+r)$ and the stated upper bound. In particular $m(B)=l=r=0$ suffices for exact rank one.

## Limits

**CHECKED, SU(2) application of the hypotheses.** For finitely many based loop generators write their holonomies as unit quaternions $(a_i,v_i)$. Half traces of the generators and their two-letter products give all $a_i$ and $v_i\cdot v_j$ via $a_i a_j-v_i\cdot v_j$. Equal Gram matrices determine the vectors up to one common orthogonal transformation by the isometry between their spans. Conjugation implements the rotations, by the axis-angle quaternion formula. A full three-dimensional span therefore leaves precisely two orbits. Inversion of every generator flips the orientation and preserves the observed data. At lower rank a reflection fixing the span identifies the alternatives. One signed volume $\det(v_i,v_j,v_k)$ for the first independent triple resolves the ambiguity. Its sign is visible in a length-three trace after subtracting scalar and dot terms.

For a finite connected spatial lattice take a spanning tree and its fundamental loops based at the root. Fix the tree links to identity by vertex transformations. Conditional on the tree, each unused independent Haar link is left and right translated by fixed group elements. Thus the loop references remain independent Haar. Residual simultaneous conjugation removes the common frame for gauge-invariant kernels. For three or more generators, rank below three has Haar measure zero by successive conditioning. Inversion gives equal conditional reference probabilities to the two signs. If $A$ is the original normalized amplitude, use $M_{st}=A(x,s;y,t)/2$ to absorb the two fair reference weights. This is an isometric change of the integral operator on invariant functions. It makes **no** assertion of inversion symmetry of the Wilson weight. The squared coarse kernel $B^2$ is exactly the observed joint density.

The number of observed traces still grows with the boundary. Nearly collinear frames are a numerical difficulty. A fixed abelian subgroup has no independent triple. This distinguishes a possible hidden SU(2) channel, with no mechanism here forcing that channel or the others to decay.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, open.** At even $D$ on each transverse shape use the symmetric positive half-period kernel normalized by $\sqrt{Z_D}$ in that direction. Then $l=r$. Compute the off-diagonal full-period return with the generator-inverted endpoint as well as the ordinary returns. If $1501(4m(B)+12l)\le1$ on all four shapes, the scalar budget passes. If $8\cdot2l(1-l)>1/100$ on the first shape the box fails. A failed upper test is inconclusive. No cutoff-uniform control of either input is known here.
- **Three-generator test (2026-12-26), CHECKED, worked.** For independent Haar triples put $s=\operatorname{sign}\det(v_1,v_2,v_3)$, and similarly $t$ at the other end. Take $A=(n+st)/\sqrt{n^2+1}$ for $n>1$. This is strictly positive, invariant at both ends and positive semidefinite. Then $B=1$, $l=r=1/(n^2+1)$ and $m(M)=2n^2/(n^2+1)^2$ by the two orthogonal modes $1,s$. At $n=32$ the observed law is a product yet $8m(M)>1/100$. At $n=256$ the sufficient test passes. These are model kernels, with no Wilson dynamics. A continuous approximation replaces $s$ by $\det/\sqrt{\det^2+\epsilon^2}$ and renormalizes. Dominated convergence gives the same strict violations for small $\epsilon$.
- **Exhaustive check (2026-12-26), CHECKED.** [Enumeration](../work/blocks.py) examined every nonzero four-by-four binary amplitude with adjacent pairs as the two labels on each side, normalized by its Frobenius norm. It computed $m(M)$ by ordered row overlaps, $m(B)$ by the coarse determinant, and the two local costs by Gram discriminants with integer square-root brackets. All 65,535 passed both bounds. Exactly 9,024 had $m(B)=0<m(M)$. [Log](../work/blocks.log).
- **Formal scope (2026-12-26), CHECKED.** [Lean](../work/Checks.lean) checks the cleared scalar slack, Gram polynomial, orientation flip, projection arithmetic, symmetric budget implication and two numerical comparisons. [Kernel log](../work/lean.log). The Hilbert-space, Haar, measure and transfer arguments are by hand.
