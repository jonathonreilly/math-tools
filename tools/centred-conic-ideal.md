---
name: Saturated bracket ideal of a centred conic
does: Recover the prime projective ideal of ratio-difference brackets using quadrics and cubics.
use_when: A torus parametrization produces Plücker brackets and naive clearing of denominators may introduce components.
kind: algebraic
field: Positroid geometry
status: proved
checked: Codex checked the chart reduction, field-degree argument and dense open parametrization.
source: https://hexagonmath.org/2612.08215v1 §4, universal centered-conic source
found: 2026-12-26
---

## Statement

PROVED. Over $\mathbb C$, $n\ge2$, take the projective closure of nonzero bracket vectors $b_{ij}=t_j/t_i-t_i/t_j$ for $i<j$ and $t_i\ne0$. Its homogeneous prime ideal is the saturation by the irrelevant ideal of the following forms for every $i<j<k<l$:
$$b_{ij}b_{kl}-b_{ik}b_{jl}+b_{il}b_{jk},$$
$$b_{ij}b_{ik}b_{jk}-b_{ij}b_{il}b_{jl}+b_{ik}b_{il}b_{kl}-b_{jk}b_{jl}b_{kl}.$$
For $n=2,3$ this list is empty.

## Why it works

CHECKED. In a nonzero bracket chart put two columns equal to the basis vectors. On the Grassmannian the cubic is the four-row determinant with entries $x^2,xy,y^2,1$ for column $(x,y)$. Subtract the two constant rows to reduce to rank at most one for $(h_i,A_i)=(x_i y_i,x_i^2+y_i^2-1)$. The rank-one base is a domain by the parametrization $(v u_i,w u_i)$ and swapping surplus $h$ factors between indices. Adjoin $x_i\pm y_i$ by their monic squares $1+A_i\pm2h_i$. Over the fraction field where $A_i=r h_i$, these radicands are distinct prime polynomials $1+(r\pm2)h_i$, independent modulo squares by valuations. The free extension therefore injects into a field. On the dense open $r\ne\pm2$ with some $h_i\ne0$, the common form $x^2-rxy+y^2=1$ factors into independent linear forms, giving columns $(1/t_i,t_i)$ up to row change. This proves the claim chartwise.

## Limits

ARGUED. Handle the point chart for two labels separately. Saturation is part of the assertion. Further elimination through Laurent monomials must respect their nonzero locus. I did not check the all-cell positive reconstruction or cactus formulas.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct application. Diagonal eigenvalue brackets would retain only commuting data.
