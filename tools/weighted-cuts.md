---
name: Random polynomial cuts with a small high-degree block
does: Makes a random affine intersection finite at a controlled weighted degree cost.
use_when: Ordinary Bézout penalizes raising the degree on all coordinates while uniform failure probability is needed.
kind: construction
field: Algebraic extremal combinatorics
status: proved
checked: CHECKED the fiber dimension subtraction and weighted point count by hand.
source: https://hexagonmath.org/2612.05745v1 §2, spaces of equations and cuts lemma
found: 2026-12-22
---

## Statement

PROVED. Work over $\mathbb F_q$ of characteristic at least five and count geometric points. Let integers $S\ge2$, $0\le P\le R$, $B-P\ge S$, $M=B+R$, $T\ge2M^2$, $N=M-P$. Set
$$u=\lceil\sqrt{6T/S}\rceil,\quad v=\lceil(24T)^{1/4}\rceil,\quad k=(1+1_{R>0})u,\quad w=k+v,\quad b=M+w,$$
and $\delta_i=\min\{j\ge4:\binom{i+j}i\ge T\}$. Use blocks $y,z,e$ of lengths $B,R,w$ and $x=(z,e)$. Fix $P$ equations $Q(x)+\sum y_i A_i(x)$ of degrees $\deg Q\le2,\deg A_i\le1$, whose bilinear $yz$ parts cut out a cone of dimension $N$ in $y,z$. Add $N$ independent uniform equations supported on all monomials of degree at most two, the cubics in $x$ and quartics in $e$. Finish with independent uniform polynomials of total degrees at most $\delta_w,\ldots,\delta_1$ in all variables. The probability of positive dimension is at most
$$q^{-2T}+b4^b q^{-T}\prod_i\delta_i.$$
Every finite result has at most $2^b(3/2)^R(5/6)^P\prod_i\delta_i$ points.

## Why it works

PROVED. Expose the leading quadratics in $y$ plus cubics in $z$. A tangent-space count on projected cones bounds the probability of a remaining cone of dimension at least $k$ by $q^{-2T}$. CHECKED. With this excluded, after $j$ main cuts each fiber over $e$ has dimension at most $N-j+k-1$ by homogenizing after cubing $y$ and squaring $z$. Components have dimension at least $b-P-j$, so their projections have dimension at least $v+1$. The unexposed pure $e$ coefficients then give at least $\binom{v+5}4\ge T$ independent restrictions. Bound containment probabilities by $q^{-T}$.

For a finite intersection replace each coordinate by a shifted power of exponent $6,4,3$ respectively, avoiding branch values. CITED Bézout gives $10^P12^N6^w\prod\delta_i$ upstairs. Divide by $6^B4^R3^w$ to recover the bound.

## Limits

ARGUED. Independence must remain after exposure. I did not audit the leading-cone probability or the subsequent flag count. Positive-dimensional exceptional fibers cannot be counted by the finite formula.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Dimension drop over finite fields gives no lower bound on real curvature or Boltzmann weights.
- Zarankiewicz problem (2026-12-22). PROVED application in §§3 and 6 to reducing the threshold for the larger forbidden side.
