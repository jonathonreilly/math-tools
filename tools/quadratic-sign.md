---
name: Opposite Gauss signs at a saturated rank bound
does: Excludes an extremal two-distance configuration by retaining a quadratic refinement of its binary rank map.
use_when: An integral moment identity loses a factor of four on reduction and a dimension comparison is sharp.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED by Codex — parity coefficients, forced quotient dimension and opposite signs for odd indices
source: https://github.com/Javilop/erdos-503-isosceles/blob/032defe7a59eaf7b2c864ed7ee9c8a00eb49ba96/paper.pdf §§2–3, Lemma 1 and (1)–(5), pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. If $d\ge5$, $d\equiv1\bmod4$, $0<a<b$ integers with $ab\equiv2\bmod4$, and every squared distance between distinct points in $X\subset\mathbb R^d$ is $2a$ or $2b$, then $|X|\le\binom{d+1}2+1$.

## Why it works

Assume $N=\binom{d+1}2+2$ points, translate one to zero and use a basis of their integer span, an even lattice by polarization and containment in the dual of an independent spanning sublattice. Write $G$ for its Gram matrix, $z_i$ the integral columns, $r$ the rank. The integral affine relations $c$ reduce to a space $W$ of dimension $N-r-1$ because the augmented columns generate $\mathbb Z^{r+1}$. Put $C=\sum c_i z_i z_i^T$, with even diagonal. Summing $(u_{ij}-a)(u_{ij}-b)=ab\,1_{i=j}$ against $c_ic_j$ for half squared distances gives
$$ab\sum c_i^2=\mathrm{tr}(CGCG)+\tfrac12(\mathrm{tr}(CG))^2.$$
Divide by four **before** reducing. On $2E_{ii}$ the right quotient is even, on $E_{ij}+E_{ji}$ it has parity $G_{ij}$, and the mixed coefficient for two off-diagonal pairs is $G_{ik}G_{jl}+G_{il}G_{jk}+G_{ij}G_{kl}$ modulo two. Terms mixed with diagonal generators are even.

CHECKED. On even words $E$ the left side reduces to $q(c)=\mathrm{wt}(c)/2\bmod2$ with nondegenerate dot polar form since $N$ is odd. Restrict $C\bmod2$ to the symplectic block of $G\bmod2$ of rank $t\le d-1$, obtaining a linear map $T$ to alternating matrices. Its kernel lies in $W^\perp$ by polarization. Thus $\binom{d-1}2=N-1-2d\le N-1-2r\le\mathrm{rank}\,T\le\binom t2$. Equality forces surjectivity and kernel $W^\perp$, where $q=0$.

Average the sign over translations by this kernel. Only $W$ survives. Put $m=(d-1)/2$. Each pair of symplectic blocks contributes two hyperbolic products, hence a factor four. The internal bits of weight $j$ have sign $(-1)^{j(j+1)/2}$. Thus $\Re(1+i)^N=2^d4^{\binom m2}\Re(1+i)^{m+1}$. But $m$ is even, $N\equiv3(m+1)\bmod8$, and the two real parts have opposite signs.

## Limits

Requires saturation and odd $ab/2$. The paper reports Lean for the abstract encoding and consequences, with the geometric encoding by hand. I did not replay it or check the external reductions for unrestricted isosceles sets.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A center parity is available but no rank-saturating affine relation space is known here.
- Two-distance extremal problem (2026-12-26) · ARGUED. Check the radical and the two signs in another residue class before trying the geometry.
