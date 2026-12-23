---
name: Sharp path weights for swap entropy
does: Localize permutation entropy to neighboring swaps with exact position costs.
use_when: A binary ordering decision is available at each step of a random permutation.
kind: bound
field: Probability
status: proved
checked: Scan author checked the square point mass
source: Hexagon 2612.04649v1 [Siyuan Li, Theorems 1 and 3, Lemma 6](https://hexagonmath.org/pdf/2612.04649v1#page=6) [2026-12-20 L308–317](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L308-L317)
found: 2026-12-20
---

## Statement

For uniform $\mu$ on $S_n$, density $f$, and $\psi$ the equal-weight Jensen gap of $x\log x$, $\operatorname{Ent}_\mu f\le\sum_{i=1}^{n-1}i(n-i)E_\mu\psi(f,f^{i,i+1})$ with sharp common factor one.

## Why it works

For next-label conditional relative entropies $A_i$ averaged under the tilted law, the order comparison gives $A_i-A_{i+1}\le(n-i)E\psi_i$. Its scalar step $((x^{2/m}+y^{2/m})/2)^m\le xy+(x-y)^2/(2m)$ follows by expanding cosh for an average of $m$ fair signs whose positive even moments are at most $1/m$. Multiply by $i$ and telescope with $A_n=0$.

## Limits

Maximum weight $\lfloor n^2/4\rfloor$. On a square the permutation point mass costs $\log16$ against entropy $\log24$, below the one-label ratio one.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed for a proposed cost-free transfer from a single label. Spatial partner swaps also alter boundary plaquettes.
