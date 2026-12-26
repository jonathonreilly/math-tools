---
name: Weighted lattice expansion by contracting whole cells
does: Bound the cost of relaxing different inequalities by different amounts while preserving integral totals.
use_when: A thin set has slack inside slices and a lattice-point injection would lose dimension factors.
kind: counting
field: Polymatroid geometry
status: proved
checked: CHECKED by Codex for both rounding errors, Jacobian, weights and the shift comparison
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Common-Integer-Polymatroid-Bases-with-Binary-Capacities-October-5-2026/polymatroid-fpras.pdf §4, shift averages, refinement witnesses and expansion costs
found: 2026-12-22
---

## Statement

PROVED · The paper bounds the count after a specified within-part expansion of two integral base polytopes by $e^{20N^{-8}}$ times the original common-base count, with $N$ its size and accuracy parameter. Here is the comparison step with the constants exposed.

CHECKED · In free coordinates on an affine slice with lattice $\mathbb Z^d$, let a bounded polytope $P$ have rows $L_i x\le b_i$ and a bounded relaxation $P^+$ have rows $L_i x\le b_i+\sigma_i,\ \sigma_i\ge0$. Suppose $a\in P$ has slack at least $s_i$ on each row. Let $r_i=\sup_{u\in[0,1]^d}|L_i u|$. Assume some $0<\theta<1$ satisfies
$$
 \theta s_i\ge(1-\theta)\sigma_i+(2-\theta)r_i
$$
on the nonconstant rows. Constant rows already hold. Let $\Phi\ge0$ be finite convex on the free space with variation from the base of every relevant unit cell at most $\kappa$. Write $Z(Q)=\sum_{z\in Q\cap\mathbb Z^d}e^{-\Phi(z)}$. Then
$$
 Z(P)\le Z(P^+)\le
 \exp(2\kappa+\theta\Phi(a)-d\log(1-\theta))\,Z(P).
$$

## Why it works

CHECKED · Replace every counted point by its entire half-open unit cell. Contract the enlarged union by $H(x)=(1-\theta)x+\theta a$. If $x=z+u$ lies above $z\in P^+$, floor $H(x)$ to $y=H(x)-v$. In each nonconstant row
$$
 L_i y-b_i\le(1-\theta)(\sigma_i+r_i)-\theta s_i+r_i\le0 .
$$
Thus the image lies in the original cell union. Convexity gives $\Phi(Hx)\le\Phi(x)+\theta\Phi(a)$. Integrate using the exact Jacobian $(1-\theta)^d$ and pay $e^\kappa$ twice to return to sums. The rounded point map need not be injective.

PROVED · For a common-base intersection the paper compares **pairs** of points first. Fix common block totals. Subdivide each side separately until witnesses have large slack on expanded rows and smaller slack where only rounding is needed. Omit one coordinate per part, recovering it by the prescribed integral total. Use $\Phi=\sum_j|x_{1j}-x_{2j}|/h$ on all nonroot coordinates of each common block. The two witnesses may differ. Only their penalized distance enters.

CHECKED · To return to equal points, suppose the original and expanded counts $Y,Y^+$ at an integer difference have normalized averages within $e^{\pm\delta}$ of their values at zero for the same shift law. An averaged factor $e^\xi$ then costs $e^{\xi+2\delta}$ at zero. To verify flatness, use [base-differences](base-differences.md) successively in root directions. If at each partial shift the log count lies in $[0,K]$ on an integer line of radius $R$, moving by $l$ with $|l|\le R/2$ costs at most $2K|l|/R$ in log count by the two end secants. The discarded tail needs a separate bound on mass times maximal count.

## Limits

CHECKED · Preserving affine totals while rounding is essential. The argument can be summed over paired slices with disjoint lattice counts and a uniform cost. It fails if a row has no slack but still moves, or the two witnesses are too far apart at the chosen smoothing width. I did not check every partition oracle or scale exponent.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. A contraction per field variable would cost at least $d\theta$ in log Jacobian. First test whether a relative comparison cancels this cost exactly on shared bulk coordinates.
- Lattice-point bounds for thin transportation polytopes, ARGUED · Try slicing off all small-slack equalities before replacing the sums by integrals.
