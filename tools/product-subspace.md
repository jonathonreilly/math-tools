---
name: Compressing a coordinatewise product space
does: Records an intermediate product space in subquadratic length with only square-root codimension loss.
use_when: Counting flags requires controlling a product without recording both spaces completely.
kind: algebraic
field: Finite field combinatorics
status: proved
checked: CHECKED the sampling exponent and common-kernel proof by hand.
source: https://hexagonmath.org/2612.05745v1 §4, first lemma on compressing subspace products
found: 2026-12-22
---

## Statement

PROVED. Let $\ell\ge1$, $q>\max(4,2\ell)$ an odd prime power, $U,V\le\mathbb F_q^\ell$, $UV$ the span of coordinatewise products and $p=\lceil\sqrt{\ell+2}\rceil$. There is an $N$ from a fixed list of at most $q^{2p\ell}$ spaces with $U_0V_0\subseteq N\subseteq UV$, for subspaces of $U,V$ of respective codimensions below $2p$. For $U=V$ take $U_0=V_0$.

## Why it works

CHECKED. Sample $p$ independent uniform vectors in each space independently. Record all cross products by their two lists. A form $\sum a_i x_i y_i$ of rank $\rho\ge2p$ vanishes on these products with probability at most $4(p+1)q^{-p^2}$. Indeed if the first sample spans dimension $j$ modulo the left radical, the subspace count gives $4q^{-(p-j)(\rho-j)}$ and the second sample costs $q^{-pj}$. The combined exponent is at least $p^2$. Union over $q^\ell$ choices and fix successful samples. Let $N$ be the product span.

Choose a maximum-rank form $B_0$ among coefficients annihilating $N$. In $B_0+tB$ for any other such form, border a maximal nonsingular block with a left and right kernel vector. This minor vanishes for every $t$ and has degree below $q$. Its linear coefficient forces $B$ to vanish on that kernel pair. Duality gives the containment.

## Limits

ARGUED. This is an existence and encoding bound. Small fields may invalidate the polynomial identity. The later flag exponents were not checked.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No transfer identified from exact annihilators over finite fields to approximate operator kernels.
- Finite-field incidence bounds (2026-12-22). PROVED use in §4. Record the intermediate space before counting flags satisfying simultaneous bilinear and trilinear constraints.
