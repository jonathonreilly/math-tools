---
name: Ordered monodromy polarization
does: Rule out all polynomial differential relations using blocks of additive continuations that need only work in one order.
use_when: Branch jumps are independent on successive thresholds but reverse loops may change earlier sheets.
kind: rigidity
field: Complex analysis and mathematical physics
status: proved
checked: Codex checked the subset sum as a germ identity, including the common regular-point requirement.
source: https://hexagonmath.org/2612.06830v3 §2 ordered-monodromy proposition and §4 threshold application
found: 2026-12-26
---

## Statement

PROVED. Let $F$ be an $M$-tuple of analytic germs. For each derivative order $r\ge0$ and degree $d\ge1$, suppose at a common continuation there are $d$ ordered blocks each containing $M(r+1)$ based loops. Each adds a germ $h_\gamma$ to $F$. For each selection of one loop per block and any subset of those loops, composing the subset in block order must give exactly $F+\sum h_\gamma$ as germs. In each block the columns $J_rh_\gamma$ of values and derivatives through order $r$ have determinant not identically zero. Then all component derivatives of $F$ are algebraically independent over $\mathbb C(z)$.

## Why it works

CHECKED. Clear denominators of a putative relation of degree $d$. Continue it to every subset and alternate with signs $(-1)^{d-|S|}$. All terms missing a selected increment cancel. The remainder is $d!$ times the symmetric polarization of the top part on the selected jets. Work over the common meromorphic germ field, so each slot ranges over a basis without having to change the loops' basepoint. The top part must vanish.

## Limits

A sequence of scalar jumps with strictly increasing singular thresholds works if later loops fix earlier jumps and each new jump is singular where all earlier ones are regular. Then independence follows by peeling the last threshold and the ordinary Wronskian criterion. Infinite sums still need analytic continuation and normal tail bounds. Mere distinctness of the thresholds does not supply these. No full audit of the spin-chain or field-theory examples.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct gap use. The threshold construction presupposes control over the singular support. Its conclusion would obstruct an algebraic ODE ansatz even in a gapless model.
