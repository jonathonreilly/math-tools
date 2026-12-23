---
name: Isolated-cycle character variance
does: Diagonalize the last-edge variance of a noisy square into nonnegative character contributions.
use_when: Old revealed edges form the other three sides and arbitrary vertex-disjoint components.
kind: algebraic
field: Lattice probability
status: proved
checked: 2511 rederived SU(2) identity, Lean checked Q8 constants, mask counts and 16 external edges
source: [Methods L375–387](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L375-L387), [Methods L537–549](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L537-L549) and [check C87–95](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L87-L95), [check C371–392](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L371-L392)
found: 2026-12-19
---

## Statement

Take two SU(2) rows with separate vertex gauge symmetry and positive semidefinite pair kernel. Use independent central link noise $r=1+(h_a-1)/p>0$, $0<p\le1$, heat multipliers $e^{-j(j+2)a}$, $a>0$. Pin all other components identically on both rows. Write $U_X,U_Y$ for square holonomies, $\chi_j$ the dimension-$j+1$ character. Given matching tree reports, the integral of the last-report pair diagonal minus marginal square is $\sum_{j\ge1}(e^{-j(j+2)a}/p)^8\mathrm{Cov}(\chi_j(U_X),\chi_j(U_Y))$ under those other pins.

## Why it works

Tree gauges eliminate three outputs. Four convolutions multiply coefficients, then root conjugation cancels dimension. Orthogonality in the last Haar output squares the fourth power.

## Limits

Incident old edges break the reduction. At interior degree six the specified isolation event has probability $\theta^3(1-\theta)^{16}$ excluding the new edge.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. A surviving density of the first character under the Hilbert–Schmidt weighting defeats that sufficient bound at fixed noise only. The check expects an unpinned pass even for weak U(1). Large components and old pins remain. Q8 variance $1/50331648$ tests normalization only.
