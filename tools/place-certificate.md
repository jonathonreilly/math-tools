---
name: Transporting an infeasibility certificate through one high-degree place
does: Turn a single geometric infeasibility test into a uniform exclusion outside the zeros of one bounded-pole minor.
use_when: A polynomial system varies over a curve and solving for generic relations would introduce uncontrolled denominators.
kind: algebraic
field: Algebraic geometry codes
status: proved
checked: CHECKED the rank transport in both directions and the weighted exception count by hand.
source: https://arxiv.org/pdf/2612.40389v1 §§2.3 and 4, Lemmas 2.2, 4.1 and 4.4, pp. 11 and 18–21
found: 2026-12-26
---

## Statement

**PROVED** in the product-system application. Let $X$ be a smooth projective geometrically integral curve over a finite field $k$, $P$ a rational point and $L(hP)$ the functions with only pole at $P$ of order at most $h$, including zero and constants. Let $F_j$ be finitely many polynomials of degree at most two in $u\ge1$ variables with coefficients in $L(hP)$, $h\ge0$ an integer. Put $D=2\cdot6^u$, $C=\binom{u+D+2}{u}$. Suppose a closed point $Q_*\ne P$ has degree $>Ch$ and the specialized equations have **no common zero over the algebraic closure** of its residue field. There is a nonzero $J\in L(ChP)$ such that the same exclusion holds at every $Q\ne P$ with $J(Q)\ne0$. Among distinct closed points of degrees at least $d>0$, at most $\lfloor Ch/d\rfloor$ can be lost.

## Why it works

**CITED** the paper imports an effective Nullstellensatz giving multipliers $H_j$ of degree at most $D$ with $\sum H_jF_j=1$ in the empty case. Comparing coefficients produces $Bx=c$ with at most $C$ rows. Solvability over an algebraic extension descends by linear algebra.

**CHECKED.** For either $B$ or its augmentation, a nonzero minor of size $r$ has pole degree at most $rh$, hence cannot vanish at $Q_*$. Zero minors remain zero. Thus the two generic ranks equal their specialized ranks and equal each other. Choose for $J$ a full-rank minor of $B$ surviving at $Q_*$. Wherever it survives, augmentation cannot acquire extra rank and the identity specializes by solving the local linear system. The total degree of the zero divisor bounds the exceptions. This procedure never specializes rational elimination multipliers with unknown poles.

## Limits

The size bound is large and useful for fixed $u$. Failure to find a rational point does not prove geometric emptiness. The polynomial $x^2+1$ over the field of three elements illustrates the distinction. Repeated geometric evaluations above the same base place cannot be counted as distinct high-degree zeros. I did not verify the external degree bound or construction of the high-degree place.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. A fixed-degree algebraic family controlling the two torus partition functions is missing. Increasing degree with volume removes the small exception budget.
