---
name: Triangular repair of localized multiplications
does: Glue local H-space structures by correcting their rational cross terms in increasing degree.
use_when: Rational agreement fails and an attempted repair might obstruct higher lifts.
kind: local-to-global
field: Homotopy theory
status: proved
checked: Lower-degree invariance and the relative-unit condition by hand (Codex)
source: https://hexagonmath.org/2612.07594v2 §6, Lemmas 6.9–6.14, Proposition 6.15 and Theorem 6.16
found: 2026-12-26
---

## Statement

PROVED (all-primes version). Suppose $X$ is a connected simple CW complex (abelian fundamental group acting trivially on higher homotopy), with finitely generated homotopy groups zero above $N$. Suppose its rational Postnikov invariants vanish. If each $X_{(p)}$ admits a multiplication with two-sided homotopy unit, so does $X$. No associativity is required.

## Why it works

PROVED. Invert a finite set $S$ covering the torsion in the homotopy groups and the orders of the integral tower invariants. Away from $S$ one has a product of Eilenberg–Mac Lane spaces. In the rational product $G$, the difference of a degree-$n$ multiplication coordinate from addition belongs to $\widetilde H^n(G\wedge G;\pi_n X\otimes\mathbb Q)$. For $Y=X_{(p)}$ lift a free summand from $K(\mathbb Z_{(p)}^r,n)$ into the **whole** $Y$. Precompose by powers of multiplication by $p$ at successive stages to kill torsion obstructions. This realizes $p^K$ times the inclusion with lower coordinates zero.

CHECKED. With a fixed strictly unital product $m$, replace $f$ by $m(f,hc)$ where $c$ factors through $Y\wedge Y$ into that Eilenberg–Mac Lane space and $h$ is the lift. On the wedge $hc$ is constant. Every mixed term up to degree $n$ involves a positive degree below $n$ from the second input, hence vanishes. Only coordinate $n$ changes there, by $p^K c_{\mathbb Q}$. Higher coordinates may change freely. PROVED. Approximate all finitely many specified deviations modulo these full local lattices with a common $\mathbb Z[S^{-1}]$-lattice element. Repeat in increasing degree, then glue relative to the wedge in the arithmetic square.

## Limits

No control of an infinite tower or higher coherence. I did not reconstruct the torsion-annihilation theorem, full-lattice comparison or homotopy pullback.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. There is no bound on the powers spent lifting across an increasing cutoff.
