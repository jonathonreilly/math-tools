---
name: Raising translation precision with a boundary strip of jets
does: Correct a polynomial shift modulo a prime power at a rank cost proportional to the number of exposed derivative rows.
use_when: A helper agrees only to first order but many consecutive Hermite rows share each output mask.
kind: algebraic
field: Diophantine geometry
status: proved
checked: Codex checked integral inversion, Taylor coefficients and the number of exceptional rows.
source: "[Taylor correction lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L1827-L1867) · [Helper interpolation layers](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L1991-L2014)"
found: 2026-12-26
---

## Statement

PROVED, finite form. Use $m$ integer nodes distinct modulo a prime $\ell$, multiplicity $\nu\ge1$, and polynomials of degree $<m\nu$ over $\mathbb Z_{(\ell)}$. Write $R_t$ for translation $f(X)\mapsto f(X+t)$ in coordinates $[U^h]f(j+U)$ at nodes $j$, $0\le h<\nu$. For integers $t\equiv t_0\bmod\ell$ and $b\ge1$ let $c_u$ be the least nonnegative representative of $(t_0-t)^u\bmod\ell^b$, including $c_0=1$. Then
$$\widetilde R=\sum_{u=0}^{b-1}c_u[Z^u]R_{t+Z}$$
is invertible, integral at $\ell$ and congruent to $R_{t_0}$ modulo $\ell^b$. For $D(R)=M(R\otimes I_q)B-(R\otimes I_q)C$, with compatible fixed inputs $B,C$ and block diagonal $M$ applying the same $q$-square mask to all orders of each node,
$$\operatorname{rank}D(\widetilde R)\le\operatorname{rank}D(R_t)+mq\min(\nu,b-1).$$

## Why it works

CHECKED. The Chinese remainder isomorphism is integral since node differences are units. Terms $u\ge b$ vanish at $Z=t_0-t$ modulo $\ell^b$. In monomial coordinates the corrected map is unitriangular. The order-$h$ row of coefficient $u$ is $\binom{h+u}u$ times the original order-$h+u$ row when $h+u<\nu$, by expanding $f(j+t+U+Z)$. The mask commutes with this row combination. Only the last $b-1$ orders can leave the original row span. The paper allows $b$.

## Limits

Use divided Taylor coefficients, including in small characteristic. Derivative-dependent masks invalidate the rank argument. Integral congruence does not bound ordinary operator norms. I did not check all height or proof-search estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no current use. A jet of a source-dependent action could share an output mask. Test whether the blocking map depends on derivative order and whether the coefficient norm grows with the number of links. There is no supplied congruence structure.
- Effective Vojta inequalities (2026-12-26) · CITED use. Keep $\nu$ much larger than $b$ to limit fractional rank loss.
