---
name: Covariant variation under slow link refresh
does: Excludes a simultaneously parallel and slowly refreshed adjoint site field with a size-independent lower bound.
use_when: The site vector depends on the very links testing whether its direction is preserved.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex checked Lemmas 5–7 and Proposition 8, including small-ball constants and the bad-box sum.
source: https://doi.org/10.5281/zenodo.25556424 Theorem 1, §§3–4
found: 2027-01-01
---

## Statement

PROVED. On periodic SU(2) Wilson tori, dimension $d\ge2$, $\beta\ge1$, integer $3\le L\le\min_j L_j$, let $X(U,x)$ be any square-integrable real three-vector, counting measure on sites. Put $A[X]=\sum_{x,i}E|X(U,x)-\operatorname{Ad}_{U_{xi}}X(U,x+\hat i)|^2$ and $H[X]=\sum_{x,e}E\operatorname{Var}_e X(U,x)$ for unit rate link redraws. Then
\[
 \|X\|^2\le6^{d+1}\left[(128d\beta+2L^2)A[X]+L^{-d}H[X]\right].
\]

## Why it works

CHECKED. Partition into rectangular boxes of widths $[L,2L)$ and in each place at least $6^{-d}$ times its volume of disjoint blocks of three sites per side. Use two adjacent elementary squares with common base in each block. Write $a,b$ for the imaginary parts of the based holonomies. A good block has $\min_{|n|=1}(|a\times n|^2+|b\times n|^2)\ge\rho^2=1/(64d\beta)$. The base value squared is at most $2\rho^{-2}$ times the block form by telescoping the two cycles and $|v-\operatorname{Ad}_g v|=2|\operatorname{Im}g\times v|$. If at least half the blocks are good, scalar Poincaré on $|X|$ with cost at most $L^2$ controls the deviation from its average. Bound that average using the good bases, giving the box cost $6^d(8\rho^{-2}+5L^2)A_{\rm box}$.

On a bad block the Gram determinant implies $|a\times\hat b|^2\le2\rho^2$ or its reverse, ignoring null zero axes. For each choose a different edge private to that square. Given the rest, its holonomy is a tilted quaternion of strength $s\le2(d-1)\beta$. Squared length in a fixed transverse two-plane has density bounded by $s I_0(s)/(2I_1(s))\le1+s/2$. Indeed Haar makes it uniform, and the two azimuth integrals multiply two $I_0$ factors whose arguments sum to at most $s$. The product is at most $I_0(s)$ by positive covariance of increasing functions of one cosine. Thus each event has conditional probability at most $1/32$.

For any random vector $F$ the weighted mass of one event is at most $\|F\|^2/16+2E\operatorname{Var}_e F$ by subtracting its conditional mean. Bound the bad-box indicator by twice the fraction of failed blocks. There are distinct private edges, so the sum costs $\|F\|^2/4+4\cdot6^d H[F]/L^d$. Sum over sites and absorb the first quarter.

## Limits

This is a joint form on link configurations and site vectors. For a scalar slow function times a constant unit vector it gives a lower bound on variation, with no matching upper estimate. For U(1) a constant adjoint unit vector has both forms zero.

## Tried on

- Wilson slow sector (2027-01-01), CHECKED. In 4D apply [exponential localization](defect-localization-su2-lattice-2026-12.md) to all translates, with two families of private edges. At rates $R/V$ a field with over a quarter of all base points failing the axis test has exponentially small squared mass. This survives selecting an eigenfunction to concentrate on that set.
