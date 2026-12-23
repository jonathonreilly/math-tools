---
name: Tensor nilpotence counted by support charts
does: An arrow zero on compact subgroups kills each properly supported class after a finite, support-dependent tensor power.
use_when: There is no uniform covering dimension but each individual representative uses finitely many slices.
kind: local-to-global
field: Equivariant K-theory
status: proved
checked: Codex checked the factorization direction and exponent by exactness.
source: Hexagon 2612.05918v1 [Lemmas 5.4 and 6.1, pp. 6–7 and §6.2](https://hexagonmath.org/pdf/2612.05918v1#page=6)
found: 2026-12-22
---

## Statement

PROVED. In equivariant Kasparov theory for a locally compact second countable group $G$, let $u:\mathbb C\to L$ be a degree-zero arrow between separable $G$-algebras, restricting to zero for every compact subgroup. Write $u_B^j=1_B\otimes u^{\otimes j}$. Let $V$ be locally compact second countable, proper with compact orbit space, covered by $m$ invariant open sets each admitting a $G$-map to $G/J$ for some compact $J$. Then $u^m_{C_0(V)}=0$. For every representative $y\in KK_i^G(C_0(V),A\otimes L^{\otimes n})$ the next $m$ tensor transitions kill $y$. The direct limit of the corresponding topological assembly sources is zero when every representative has such a support.

## Why it works

CITED induction projection formula gives the one-chart case by writing the open set as $G\times_J S$. For one open $O$ with closed complement $F$, the source constructs an equivariantly semisplit restriction extension using a compactly supported cut-off and a second bump equal to one on its support. CHECKED. Since $u_{C_0(V)}$ vanishes after precomposition from the ideal, exactness in the first variable factors it through $C_0(F)$. Slide the remaining powers across this factorization by naturality. The cover of $F$ has one fewer set. Sliding across $y$ proves the class statement.

## Limits

A classwise power cannot be used as a uniform exponent. Proper supports and equivariant splitting matter. I did not check the construction of all compact-subgroup tests or the full telescope comparison.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. The argument proves exact vanishing of classes with varying powers. A mass-gap bound needs one physical scale for a dense family.
- **Baum–Connes conjecture with coefficients (2026-12-22)** The paper uses the telescope to collect kernel and cokernel for a fixed group. The support argument alone gives no analytic vanishing.
