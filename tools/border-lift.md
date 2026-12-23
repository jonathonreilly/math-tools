---
name: Removing constant-rank borders on the projective plane
does: Lifts generic excess rank at most one to a constant row or column compression.
use_when: A three-variable pencil has globally injective and surjective borders.
kind: algebraic
field: Matrix pencils and vector bundles
status: proved
checked: CHECKED the twists, nonvanishing bounds and elimination by hand.
source: https://hexagonmath.org/2612.05736v1 §4, border dichotomy (1) and (3)
found: 2026-12-22
---

## Statement

PROVED. Over an algebraically closed field of any characteristic let $M=\left(\begin{smallmatrix}P&B\\ C&0\end{smallmatrix}\right)$ have homogeneous linear entries in three variables. Write $P$ of size $m\times n$. At every projective point $B$ has full column rank $b$ and $C$ full row rank $c$, allowing empty borders. If $\delta=\mathrm{rank}_{F(t,x,y)}M-b-c\le1$, then $P=BW+AC+R$ for constant $W,A$, where $R=0$ for $\delta=0$ and otherwise $R=uv^T$ with one factor constant and the other linear. Thus the minimum number of rows and columns covering all entries after constant invertible basis changes is exactly $b+c+\delta$.

## Why it works

PROVED. Form $K=\ker(C:\mathcal O^n\to\mathcal O(1)^c)$ and $E=\mathrm{coker}(B:\mathcal O(-1)^b\to\mathcal O^m)$. Elimination identifies the excess with the rank of $K(-1)\to E$. At rank one saturate the image in $E$. CITED. A saturated rank-one subsheaf here is reflexive and is a line bundle $\mathcal O(a)$, and $H^1(\mathbb P^2,\mathcal O(j))=0$ for all integers $j$.

CHECKED. Twist the quotient sequence by $-a$ and the dual kernel sequence by $a+1$. Surjectivity on sections lifts the two factors to forms of degrees $-a$ and $a+1$. Both are nonzero, forcing $a=-1,0$. Subtract their product. The remaining map to $E$ factors through $C(-1)$, lifting to $A$ by the same vanishing. The remainder factors through $B$ by a map between equal twists, hence constant $W$. Eliminate these terms by constant operations. Generic rank gives the opposite bound.

## Limits

PROVED in §4. At excess two the paper gives a size-12 pencil of generic rank ten with full noncommutative rank. I did not replay its blow-up determinant or the small-rank classification. Generic border rank alone does not give these bundles. The decomposition here is over the algebraic closure.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No clear application. Check for rank loss on commuting holonomies before using bundle elimination, and note that an exact rank bound carries no singular-value scale.
- Maximal noncommutative rank at fixed pencil dimension (2026-12-22). ARGUED, open beyond the tables. Reduce the residual pencil to three variables and check its entire degeneracy locus first.
