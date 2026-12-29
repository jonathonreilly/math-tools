---
name: Certifying a real rank jump by a modular tangent
does: Lifts a rank increase detected on the kernel and cokernel to a smooth real deformation inside a constrained matrix family.
use_when: An easy positive starting matrix has too much symmetry or too many atomic annihilators, and a nearby matrix of the same rank is needed.
kind: computation-to-proof
field: Real algebraic geometry
status: proved
checked: Codex built a separate integer-point certificate modulo 101 and checked the real lifting argument by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hyperbolicity-Cones-Without-Semidefinite-Lifts-October-5-2026/nonliftable-hyperbolicity.pdf §3 and Appendix A, rank certificate for the Hankel seed and deformation
found: 2026-12-26
---

## Statement

**PROVED** in the Hankel construction. For a differentiable matrix family $D(t)$ with $D(0)=D$ of rank $r$, write $\dot D=D'(0)$. If the induced map $\ker D\to\operatorname{coker}D$ has rank $s$, then $\operatorname{rank}D(t)\ge r+s$ for all sufficiently small nonzero $t$. Equivalently
\[
 \operatorname{rank}\begin{pmatrix}D&0\\ \dot D&D\end{pmatrix}=2r+s .
\]
For an arithmetic certificate one needs a genuine real arc tangent to the chosen direction, a characteristic-zero upper bound $r$ attained in the reduction, and bases and derivatives defined over rationals with denominators invertible at the prime. Then rank at least $2r+s$ modulo the prime suffices. Only lower bounds on ranks lift this way.

**PROVED** example. Let $H$ be homogeneous real quadratics in $x_0,\ldots,x_7$, $L=x_0$ times the linear forms, and call variables other than $x_0$ pure. A Hankel form has $T(u,v)=\ell(uv)$ for a linear functional on quartics. There exists $T\succeq0$ of rank 20, positive definite on $L$, such that for $J=\ker T$, $H_0=L^{\perp_T}$ and $K$ the pure parts of $J$, multiplication embeds $\operatorname{Sym}^2 K$ into quartics, $K$ times pure linear forms spans all pure cubics, and $\dim(JH_0)=321$. Products of subspaces denote spans.

## Why it works

Reduce the constant matrix to a unit block and zeros. In the complementary block the Schur complement of $D(t)$ equals $tF+o(t)$, with $F$ the induced map. The same elimination in the two-level matrix leaves $F$ and two unit blocks. Changing a varying basis adds terms of the form $AD+DB$ to the derivative, invisible to this test.

**CHECKED, separate witness.** The paper uses two cyclic orbits, restricted tangents and symmetry to pass between weights. [hankel.py](../work/hankel.py) instead uses twenty ordinary integer points in the chart $x_0=1$. Starting with $z=1$ replace $z$ by $48271z\bmod 2147483647$ before each coordinate and use its residue modulo 101 for each of seven coordinates of each point in order. Give each point mass one. Use lexicographic monomials. Write $T$ as the evaluation Gram matrix. Over $\mathbb F_{101}$ compute null bases of $T$ and its first eight rows for $J,H_0$. The [output](../work/hankel.log) gives ranks $20,8$ for $T,T|_L$ and $136,84$ for the two pure products. The first two ranks are maximal by construction. The last two are maximal by dimension. Thus all four hold over the reals.

Use **all** quartic coordinates for the tangent. Solve $\ell_1(JJ)=0$ by row reduction. The 136 independent equations leave 194 free coordinates. Use successive residues from the same stream as their values. Since the pivot minor is a unit at 101, the same free coordinates lift to an exact rational solution with that reduction. For $T_1(u,v)=\ell_1(uv)$ solve $TJ'=-T_1J$ and its first-eight-row analogue for $H_0'$ with free coordinates fixed. In a basis splitting off $J$, the differential of the rank-20 Schur equation is precisely restriction of a Hankel variation to $J\times J$. Surjectivity follows from the 136 independent products, so the implicit function theorem realizes this tangent on a smooth rank-20 arc. Positivity on the surviving eigenvalues and both product ranks persist nearby.

Let $D$ list the products $JH_0$ in 330 quartic rows and 448 columns, with derivative by the product rule. **CHECKED** modular rank 302 and induced rank 19, by multiplying the derivative between left and right null bases. The bordered rank is 623. To see why rank 302 is exact over the reals, the twenty point evaluations are independent on quartics by multiplying the independent quadratic test data by $x_0^2$. They annihilate $JH_0$. Seven translations and one dilation supply eight more independent annihilators. They preserve the pure parts, so the kernel changes in $L$, and differentiation of $TJ=0$ gives annihilation on $JH_0$. Point reweightings have zero kernel derivative. In chart coordinates write a kernel element as $p+b(p)+a(p)$ by descending degree. A zero derivative from translation $t$ and dilation $\alpha$ requires $\alpha b(p)=\partial_t p$ and $2\alpha a(p)=b(p)(t)$. If $\alpha=0$, cubic spanning forces $t=0$. Otherwise translating by $t/\alpha$ makes the kernel pure. Cubic spanning would then kill all cubic and quartic moments, giving rank at most $8+1$. Thus the characteristic-zero bound is $330-20-8=302$. On the arc, overall scaling and the eight affine motions still give nine independent annihilators. The deformed rank is therefore exactly 321.

## Limits

The finite computation is an independent arithmetic witness, not a Lean proof. I did not verify the paper's individual modulo-seven minors. The real upper bound is indispensable because an increase in the base rank can consume twice that much of the bordered rank. A tangent at a singular point need not integrate to a curve.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct estimate. This could test whether a proposed finite moment relaxation admits new constrained variations around an atomic measure. First check the derivative onto the kernel block and whether the allowed variations preserve the actual Wilson law. A rank jump alone gives no uniform mass estimate.
