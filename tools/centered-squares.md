---
name: Projecting entrywise squares to control cubic skew
does: Bound the third moment of a doubly centered array sharply and reconstruct its near extremizers from the margins of its square.
use_when: An interaction remains after row and column effects have been subtracted.
kind: bound
field: Matrix inequalities
status: proved
checked: CHECKED the projection, variance, weighted cancellation and product estimate by hand. The final rounding constant was not independently checked.
source: https://hexagonmath.org/2612.09687v1 §§2–5, centering the squares, product approximation and stability
found: 2026-12-29
---

## Statement

PROVED. Let $A$ be a real $k\times m$ array with zero row and column sums and Frobenius norm one. Suppose $4\le k\le m$ or $k=3,m\ge5$. Set
$$\lambda_n=(n-2)/\sqrt{n(n-1)},\quad H_n=\lambda_n^2+1/n,\quad
\alpha=\lambda_k\lambda_m,\quad g=\alpha^2-1/(km).$$
Then $T=\sum A_{ij}^3\le\alpha$. For $b_p^{(n)}=(ne_p-\mathbf1)/\sqrt{n(n-1)}$, the products $b_p^{(k)}(b_q^{(m)})^t$ attain equality, and squared distance to the nearest such product is at most $2400(1-T/\alpha)$. More directly, if $r,c$ are the margins of $B_{ij}=A_{ij}^2$ and $Q=(r-\mathbf1/k)(c-\mathbf1/m)^t/\alpha$, then
$$\|A-Q\|_F^2\le2(1+H_k/g)(1-T/\alpha).$$

## Why it works

CHECKED. Double-center $B$ to $Z$. With $R=\|r\|^2,C=\|c\|^2,U=\|B\|_F^2$, one has $T=\langle A,Z\rangle$ and $\|Z\|^2=U-R/m-C/k+1/(km)$. The zero-sum vector fourth moment bound (reproved in §2 by Cauchy on all but two coordinates) gives $U\le H_m R$ and $U\le H_k C$. Weight the second by $1/(kH_k)$ and the first by the complement. The $C$ term cancels and $\|Z\|^2\le\alpha^2-g(1-R/H_k)$.

Normalize each nonzero column of $B$ by $c_j$. These vectors average to $r$ under weights $c_j$, so $\|B-rc^t\|^2\le H_k-R$ by $c_j^2\le c_j$. Since $Z-\alpha Q=B-rc^t$, expand $\|\alpha A-Z\|^2$ and add $(g/H_k)\|Z-\alpha Q\|^2$. The sum is at most $2\alpha^2(1-T/\alpha)$, yielding the product estimate by weighted Cauchy.

## Limits

At $3\times3$ the maximum is $1/\sqrt{18}$. At $3\times4$ the maximum is still $\alpha$ but maximizers are not isolated. With two rows the cubic is zero. This is a signed third moment.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Use on equal-mass boundary bins after removing both marginals, to diagnose localized large skew. Failed as a stand-alone bound. A checkerboard of alternating signs on even dimensions has zero cubic at any chosen variance. An additional nonabelian inequality would have to exclude cancellations, and a third moment alone cannot control purity.
