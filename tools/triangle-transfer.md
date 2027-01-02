---
name: Transfer of a triangle defect before taking coinvariants
does: Detect which cyclic restrictions can see the defect of three order-p lifts.
use_when: An extension splits over individual directions and only compatibility across directions carries information.
kind: algebraic
field: Equivariant topology
status: proved
checked: Codex · checked the collecting sign, the norm identity and the external transfer
source: https://hexagonmath.org/2612.09416v1 §§7–8, period extensions and recovery from boundary spheres
found: 2026-12-29
---

## Statement

PROVED · Let $p$ be an odd prime and let an extension of $G=\mathbb F_p^2$ by an abelian group $M$ have order-$p$ lifts $A,B,C$ of $P,Q,-P-Q$, with $P,Q$ independent. Use additive notation in $M$, with left action by conjugation. Set $Z=ABA^{-1}B^{-1}$, $D=ABC$, $N_R=\sum_{a=0}^{p-1}R^a$ in operator notation. Then
$$N_P Z=N_Q Z=0,\quad N_{P+Q}D=-\sum_{a=0}^{p-1}P^a\sum_{b<a,\ b\ge0}Q^bZ,\quad N_G D=0.$$
For a line $H$, transfer $T_H:M_G\to M_H$ on coinvariants sums over coset representatives. It kills $[D]$ outside the three lines. On $H=\langle P\rangle$ it gives $-\!(Q-1)^{p-2}[Z]_H$.

## Why it works

CHECKED · Commute $A^p$ and $B^p$ with the other lift. In collecting $(AB)^p$, moving the next $A$ past $B^a$ contributes the negative row shown above. Also $AB=DC^{-1}$, giving the left side. Multiply by $N_P$ for the full norm. Modulo $P-1$, the coefficient of $Q^b$ becomes $b+1-p$ and $p[Z]_H=0$. The binomial expansion gives the stated power. For an external line each lift cycles all cosets, so group transfer contributes its trivial $p$th power. The inverse image of $H$ has commutator subgroup $(h-1)M$ for a generator $h$.

## Limits

The order of operations matters. Passing first to full coinvariants loses the transverse differences. Recovery of a specific class requires extra module isomorphisms in the paper. I did not check the heat-flow correspondence or the integral lattice decompositions.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use identified. The three distinct lines and odd characteristic preclude applying this detector verbatim to the order-two center of SU(2).
