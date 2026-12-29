---
name: A finite quadratic cover excluding small curves
does: Adjoin commuting square roots of generic quadrics and force every projective curve on the cover to exceed a given degree.
use_when: Later enlargements are finite and preserve the hyperplane line bundle but general-position assumptions must survive them.
kind: construction
field: Algebraic geometry
status: proved
checked: Codex · Checked the loss of independent blocks, square-class argument and center calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §3.3–3.4
found: 2026-12-27
---

## Statement

PROVED · For $n\ge2$, $D\ge1$ integers, let $d_*=\binom{n-1+D}{D}^2$. Take $m\ge2$ with $2^{m-d_*}>D$. Choose $m$ quadrics $q_i$ in $n$ variables with all coefficients jointly algebraically independent over $\mathbb C$. In projective space with coordinates $x_1,\ldots,x_n,s_1,\ldots,s_m$, impose $s_i^2=q_i(x)$. Over any algebraically closed extension of the coefficient field this finite cover of $\mathbb P^{n-1}$ has no integral curve of degree at most $D$. The exclusion persists through any finite graded enlargement generated in degree one with the original degrees unchanged. The quadrics can be chosen with commuting linear square roots over a central division algebra. For $n=1$ finiteness already suffices.

## Why it works

PROVED · If a curve upstairs maps with degree $d$ to $Z$, its degree is $d\deg Z$. A curve of degree at most $D$ downstairs is defined over an algebraically closed subfield of transcendence degree at most $d_*$ over $\mathbb C$. Use the equation in pairs of hyperplanes whose intersection meets $Z$, of bidegree $(\deg Z,\deg Z)$. Recover the support by requiring incidence for all pairs through the candidate point.

CHECKED · With $r=\binom{n+1}2$, scan whole blocks and retain a block only if it contributes $r$ independent coefficients. Each rejection still contributes at most $r-1$ after adjoining all retained blocks. Total transcendence degree is at least $mr-d_*$, so at least $m-d_*$ blocks survive. Their divisors on $Z$ have disjoint simple zeros away from singularities and a chosen coordinate hyperplane. Taking valuations of $q_i/x_j^2$ there proves independence modulo squares. Hence $d\ge2^{m-d_*}$. Finiteness in degree one leaves no base point for projection and pulls back $\mathcal O(1)$ unchanged, so degrees cannot fall on further covers.

For realization choose an even number of linear forms $L_j$ whose squares span all quadrics. In a signed Laurent algebra take invertible generators $y_{ij}$ anticommuting within rows, commuting across rows. Localize over the field of central independent squares. Leading monomials exclude zero divisors, parity bounds the dimension, and a central parity vector in a row has each coordinate equal to its total parity. Even length forces zero. Now $\sum_j y_{ij}L_j$ squares to $\sum_j y_{ij}^2L_j^2$ and distinct rows commute. Full rank gives independent quadratic coefficients.

## Limits

Cost grows very rapidly with $D,n$. Genericity for one preassigned curve would be insufficient because the putative curve may depend on the quadrics. I did not independently reconstruct the full descent of the incidence equation.

## Tried on

- Eisenbud–Green–Harris (2026-12-27) — PROVED use in §3 to exclude low-degree gradient images even after further root constructions.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. The independent algebraic coefficients have no associated probability or physical length scale.
