---
name: Charlier bounds with unequal set sizes
does: Improves the leading intersection bound without requiring a uniform row size.
use_when: Set sizes are of order square root of the universe and intersections have a fixed integer cap.
kind: bound
field: Extremal set theory
status: proved
checked: CHECKED Gram approximation, separable expansion, absorption and cubic identity by hand.
source: https://hexagonmath.org/2612.05743v1 §§2–4, sets lemma and cubic test
found: 2026-12-22
---

## Statement

PROVED. Define $C_j(u;x)=j![z^j]e^{-xz}(1+z)^u$. Fix integer $B\ge1$, $\lambda>0$ and $F=\sum_{j=1}^d f_j C_j(\cdot;\lambda)$ with $d\ge2$, every $f_j>0$, $F(0),\ldots,F(B)\le0$. If $b$ subsets $S_i$ of $[M]$ intersect pairwise in at most $B$ points, then
$$\sum|S_i|\le b\sqrt{\lambda M}+O_{B,F,\lambda}(b+M^{(d+1)/2}).$$
For $B>1$ use $\lambda=B-\sqrt B$, $z_0=(\sqrt B-1)^2$ and $F(u)=(u-B)(u-z_0)^2=C_3+(\lambda+2-z_0)C_2+2\lambda C_1$.

## Why it works

CHECKED. Restrict first to $w_i=|S_i|=\sqrt M(\sqrt\lambda+e_i)$ with $0\le e_i\le\epsilon$. Center indicators $\xi_i=1_{S_i}-w_i/M$. Use the positive semidefinite Gram kernels $K_j=j![z^j]\prod_v(1+z\xi_i(v)\xi_k(v))$. For distinct rows the $X=|S_i\cap S_k|$ common sites give $(1+z)^X$ to coefficient error $O(M^{-1/2})$. Elsewhere the sum of products is $-w_iw_k/M+O(M^{-1/2})$ and the sum of squares $O(M^{-1/2})$. Thus $K_j=C_j(X;w_iw_k/M)+O(M^{-1/2})$.

Shift the basis to this new parameter. For $\tau=w_iw_k/M-\lambda$, coefficients are $P_j(\tau)=\sum_{l\ge j}f_l\binom lj\tau^{l-j}$ with $f_0=0$. The constant pays at least $f_1\sqrt\lambda(e_i+e_k)$. For $j>0$ replace $P_j$ by $P_j(\sqrt\lambda e_i)P_j(\sqrt\lambda e_k)/f_j$. The difference vanishes on both axes, hence is $O(e_i e_k)$. Sum and restore the Gram diagonals. For $b_0$ selected rows, $E=\sum e_i$, obtain $b_0 E\lesssim E^2+b_0M^{d/2}+b_0^2/\sqrt M$. Absorb using $E\le\epsilon b_0$. Trim larger rows to half the allowed excess to bound their number by $O(M^{d/2})$, then use Cauchy on point degrees for their original sizes.

## Limits

ARGUED. The error is lower order relative to $b\sqrt M$ when $M^{d/2}=o(b)$. A missing positive coefficient spoils separation. I did not verify the higher polynomial optimization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. For a positive character kernel with two varying boundary normalizations try matching each axis by a product of one-variable factors. Test first whether the residual is bounded by a product of deviations with a cutoff-independent constant and the diagonal cost stays small. U(1) shares positivity.
- Zarankiewicz problem (2026-12-22). PROVED in §3. Restrict to the common support of $t-2$ random rows of a forbidden $t$ by $s$ all-ones pattern to get $B=s-1$.
