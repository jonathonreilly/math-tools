---
name: Shared Gaussian gradient budget for many odd coordinates
does: Suppress the mean selected label by counting independent sign symmetries.
use_when: Many components of a smoothed selector are odd under several block flips.
kind: concentration
field: Gaussian analysis
status: proved
checked: Scan author checked parallel cuts on the gauge quotient
source: Hexagon 2612.04747v1 [Yan Ru Pei, Lemma 4](https://hexagonmath.org/pdf/2612.04747v1#page=3) [2026-12-20 L255–268](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L255-L268)
found: 2026-12-20
---

## Statement

For a finite set of unit-ball labels $v$ with nonempty closed sets $S_v$, maximize $g\cdot v-\lambda\operatorname{dist}(z,S_v)$, $\lambda\ge0$, $g,z$ independent standard Gaussian vectors. Let $H(z)$ be the winner averaged over $g$. Suppose disjoint block negations of $z$ permute sets by diagonal label sign changes, each coordinate reversed by at least $k>0$ blocks. Then $E\|H\|^2\le\pi^2\lambda^2/(4k)$.

## Why it works

For maximum $F$, Gaussian integration gives $H_i=E_g g_i F$. Bessel bounds the sum of squared gradients by $\lambda^2$. Rotate each block through an independent copy to its negative over angle $\pi$. Cauchy–Schwarz charges four times the odd second moment to $\pi^2$ times the block energy.

## Limits

Disjoint supports without independent Gaussian blocks do not supply this gradient budget.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed for counting parallel center cuts. Two parallel flips compose to a gauge transformation. Winding traces see the same sign each time and contractible loops see none.
