---
name: Rigidity of commuting flows by extreme jet indices
does: Determine nonlinear commuting flows from a mixed equation and their linear shifts.
use_when: Each coefficient sees finitely many fields but the linear evolution shifts their indices in opposite directions.
kind: rigidity
field: Integrable systems
status: proved
checked: CHECKED the extreme-index coefficient comparison and propagation in both directions by hand.
source: https://arxiv.org/pdf/2612.37202v1 §5, Lemmas 5.1–5.2 and proof of Thm. 1.1, pp. 11–13
found: 2026-12-28
---

## Statement

PROVED (algebraic step). Work over $\mathbb Q((Q))$ with independent jets $b_i^{(s)}=\partial_x^s b_i$, $i\in\mathbb Z$, $s\ge0$, and formal parameter $\epsilon$. Each coefficient at a fixed order and polynomial degree uses finitely many jets. Let $\Delta=\partial_x S$ with $S=\sinh(\epsilon\partial_x/2)/(\epsilon\partial_x/2)$. Extend $A b_i=\Delta b_{i+1}$, $B b_i=Q\Delta b_{i-1}$ by Leibniz and commutation with $\partial_x$. For homogeneous $f$ of degree $d\ge2$, $ABf=Q\Delta^2 f$ implies $f=0$.

Consequently two pairs of mutually commuting evolutionary derivations (commuting within each pair), vanishing at zero and having linear parts $A,B$, coincide if their mixed compositions agree on every $b_i$. Additional zero-at-origin flows commuting with both are determined by their action on $b_0$.

## Why it works

CHECKED. Pass to the lowest nonzero $\epsilon$ coefficient $h$. Now $\Delta$ becomes $\partial_x$. The kernel of $B_0$ is scalar because acting on the least field index produces an otherwise absent lower index multiplying each corresponding partial derivative. For greatest index $M$ of $h$, the coefficient of $b_{M+1}^{(s+1)}$ in the equation is $B_0(\partial h/\partial b_M^{(s)})=0$. These partials have positive degree, contradicting maximality.

At the first differing degree the errors $F_i,G_i$ satisfy $AG_i+Q\Delta F_{i-1}=BF_i+\Delta G_{i+1}=0$. Eliminate $G$ and apply the lemma. For a further difference $H$, commutation gives $AH_i=\Delta H_{i+1}$ and $BH_i=Q\Delta H_{i-1}$. Since $\Delta$ is injective in positive degree, zero at index zero propagates.

## Limits

Linear $f$ can solve the equation. Cyclic indexing or infinitely supported coefficients defeat the extreme-index proof. The paper gets the mixed equation using a degree-one relative invariant. I did not check its localization and gluing inputs.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. An ordered loop hierarchy would need two commuting shifts and independent extreme jets. Intersecting Wilson loops split and satisfy trace identities, so there is no such verified reduction.
