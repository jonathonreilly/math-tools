---
name: A not-all-equal constraint from a frustrated cube
does: Implements a signed ternary constraint by eliminating one column of an Ising cell of known minimum energy.
use_when: Local optimal values are easy but compatible minimizers may encode a constraint problem.
kind: construction
field: Spin glasses and combinatorial optimization
status: proved
checked: Codex derived the allowed patterns and the energy from frustrated squares
source: https://hexagonmath.org/2612.08087v1 Appendix A, clause cell and network lemmas. See also the degeneracy dichotomy in Hard witnesses
found: 2026-12-26
---

## Statement

**PROVED.** On the unit cube use spins $s_v=(-1)^{x_v}$ and $H=-\sum W_{uv}s_us_v$. Give the two edges $(0,0,z)(1,0,z)$ weight $-1$ and the other ten weight $+1$. Then $\min H=-8$. Every minimizer is constant on each vertical column. In cyclic column order $00,10,11,01$ its bits are $0000,1000,0100,1001$ or their complements. After eliminating $00$ the constraint is that $(x_{10},1-x_{11},x_{01})$ are not all equal. Switching weights by the product of chosen endpoint signs constant along each column realizes arbitrary input negations.

## Why it works

**CHECKED** by a direct layer argument. The sign product is negative around each horizontal square, forcing at least one unsatisfied edge in each disjoint layer. The constant state attains two. Thus every vertical bond must agree and both squares have the same unique defect. Moving it around the square gives the four patterns up to global flip. Projection omits just $010,101$ before the middle negation. Equalities joining copies of each variable along a connected network then make simultaneous saturation equivalent to the corresponding clause system, provided private bits are independent and there are no extra constraints.

## Limits

**ARGUED.** The cell alone gives no hardness theorem on a fixed geometry. The paper needs compatible ports, wires and fan-out. I did not replay their routing or the conditional complexity bounds. A sum of lower bounds gives an energy certificate only when simultaneous saturation is known.

## Tried on

- **Yang–Mills (2026-12-26), failed as a direct route.** Knowing a minimum gives no count of low modes. Two uncoupled cells have the same additive certificate with multiplicative degeneracy. A centre-only reduction also removes the noncommutative degrees of freedom.
