---
name: A noncommutative norm test for simultaneous vanishing
does: Pack several structured matrix zero tests into one small matrix with a rank gap.
use_when: Matrices have both a short cyclic band and low polynomial degree along its diagonals.
kind: algebraic
field: Finite-field linear algebra
status: proved
checked: Codex by hand, checked the leading coefficient, subsampling and rank loss
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000157-rigid-matrices-np-oracle/tex/merge.tex#L21-L49 (Norm test. Definitions in code.tex lines 72–90)
found: 2026-12-22
---

## Statement

PROVED. Let $t\ge5$, $t^7\mid N$, $z=N/t^3$ and $K$ a finite field containing a primitive $N$th root $\omega$. Index from zero. Let $X_{uu}=\omega^u$ be diagonal and $Y_{u,u+1}=1$ the cyclic shift. Each $M_l$ ($1\le l\le t$) belongs to the span of $X^iY^j$, $0\le i,j<z$. For a basis $\theta_l$ of the degree-$t$ extension of $K$, Frobenius $F$ over $K$ and linear retraction $\psi$ to $K$, form
$$Z=\psi\left(\prod_{a=0}^{t-1}\sum_l F^a(\theta_l) M_l\right),\quad
B_{uv}=\sum_{a=0}^{t-1}(Y^{aN/t} Z Y^{-aN/t})_{tu,tv},\quad u<2z,\ v<3z.$$
Use increasing product order and entrywise $\psi$. Either all inputs vanish or $\operatorname{rank}B>z$. Perturbing each input by rank at most $\rho$ changes the output by rank at most $t^4\rho$.

## Why it works

CHECKED. The first factor is nonzero for a nonzero tuple. Order monomials by $(j,i)$ lexicographically. Since $YX=\omega XY$ and exponents stay below $tz<N$, the leading term of the product has indices $(tj,ti)$ and coefficient a root of unity times a nonzero field norm, fixed by $\psi$. Conjugation summation removes powers of $X$ not divisible by $t$ and multiplies retained ones by $t\ne0$. Sampling removes the other shift powers. The last diagonal $j$ evaluates a degree-$i$ polynomial at $2z$ distinct $\omega^{t^2u}$. More than $z$ surviving entries give a triangular minor. For perturbations, summation in each factor and telescoping cost $t^2$, entrywise retraction costs at most $t$ by expanding a rank-one vector in the field basis, and conjugate summation costs $t$.

## Limits

Without the input band the leading term may wrap or vanish. The note has separate membership tests. I did not check its descent to constant-size fields.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Spin cutoffs lack this finite-field band. The rank test detects exact zeros and gives no estimate on small trace tails.
- Explicit matrix rigidity (2026-12-22) — PROVED use for packing verification equations in the source.
