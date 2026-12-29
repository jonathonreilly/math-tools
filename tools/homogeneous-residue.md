---
name: Selecting a master integral by a homogeneous variation
does: Extract the one surviving square coefficient in a differential reduction without computing the other coefficients.
use_when: A differential identity holds before integration and the homogeneous solution shifts a Laurent exponent to minus one.
kind: algebraic
field: Perturbative many-body theory
status: proved
checked: CHECKED by Codex by differentiating the formal identity, testing a total derivative and checking both normalizations.
source: https://doi.org/10.5281/zenodo.25650043 §6, Theorem C, (6.1), pp. 25–26
found: 2026-12-26
---

## Statement

**PROVED.** Set $w=1+u^2$, $R=1-u\arctan(1/u)$, $q=1/w-R$. Work in a rational differential algebra with $uR'=R-1/w$. Let $y=R$ or $q$. Suppose a multiplier $U$ of $\log R$ or $\log(-R')$, respectively, has a **formal** reduction
$$
U(u,y)=\gamma y^2+\sum_{b\ge1,\ c\ge2}\beta_{bc}\,y^c w^{-b}
+\frac{d}{du}\big(uV(w,w^{-1},y)\big)
$$
with constant coefficients, a finite sum, and $V$ polynomial in the displayed arguments. Then
$$
\gamma=\frac{[u^{-2}](\partial_yU)(u,y(u))}{2A_y},
\qquad A_R=1/3,\quad A_q=2/3 .
$$
Differentiate at fixed $u$ **before** substituting the physical Laurent series at infinity. This selects the coefficient of the unreduced square. To interpret it after integration also check that the derivative terms, including boundary terms, introduce no further copy of the square integral.

## Why it works

**CHECKED.** Send $R$ to $R+\lambda u$ and hence $q$ to $q-\lambda u$. This preserves the differential equation. Extract $[\lambda u^{-1}]$. Every derivative vanishes under this test since the sole candidate would differentiate a constant. Each retained weighted power contributes $O(u^{3-2c-2b})$ at first order, hence no residue. For $y\sim A_y u^{-2}$, the square contributes $\pm 2A_y$. The same sign occurs on the left and cancels. For instance $(uR^2)'=3R^2-2R/w$ gives $[u^{-2}](6R-2/w)=0$.

**PROVED** application. The electric multiplier and the magnetic multiplier including both transverse directions have the same extracted partial derivative coefficient. The normalizations force the resulting factors to be in ratio $2:1$ whenever nonzero. The paper then sums their common series by Lagrange inversion.

## Limits

Never integrate the growing auxiliary solution. For an identity known only on the physical branch one needs an algebraic justification for lifting it. Here $R$ has infinite monodromy around $i$ from the logarithm in the arctangent, excluding an algebraic relation over rational functions. Logarithms in the primitive or another term with the same residue can defeat the projection. I did not check the all-orders reduction to the prescribed form.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED untested. In a finite closed system of identities for loop integrals, look for a homogeneous deformation respecting every identity and pairing with just one undetermined coefficient. Failure of closure or a second surviving residue kills the selector. Even exact perturbative coefficients need separate control of effects smaller than any power.
