---
name: Forbid simultaneous activity by cyclic bijection tests
does: Compile an exclusion of local dependencies into a family of finite permutation checks.
use_when: Each output can be varied independently along one private input direction.
kind: logic
field: Tiling reductions
status: proved
checked: Codex checked injectivity and collision directions including a one-channel cycle. Authors’ Lean build not replayed.
source: https://arxiv.org/pdf/2612.35666v1 §3.2 and https://slef.github.io/one-tile-paper/slop.pdf §5 pp. 18–19
found: 2026-12-26
---

## Statement

PROVED. On a nonempty finite cycle of indices $j$, let $P_j$ be finite abelian output groups and $c_j:D_j\to P_j$ arbitrary maps on nonempty finite sets. For every tuple of functions $f_j:P_{j-1}\to D_j$ test bijectivity on $\prod P_j$ of
$$e\mapsto(e_j+c_j(f_j(e_{j-1})))_j.$$
Every test passes iff at least one $c_j$ is constant. In the source $D_j$ parametrizes allowed backward shifts at a fixed target and coordinates outside the cycle are held fixed. Private witnesses across channels must coexist.

## Why it works

CHECKED. A constant breaks the cycle, making its output invertible for $e_j$ immediately, then solve forward. If all vary choose $a_j,b_j$ with $\epsilon_j=c_j(a_j)-c_j(b_j)\ne0$. Take $f_j(0)=a_j$, $f_j(\epsilon_{j-1})=b_j$. Inputs $0,\epsilon$ collide. This works even on a cycle of length one.

PROVED use. With a separate live digit for each symbol, rule out unequal simultaneous digits on two copies, each with at least one active digit. This forces a common singleton. Forbid tuples by testing distinct copies. Add a frame channel to guard a directional constraint. On an odd prime square with $i^2=-1$, $J(t,u)=(it,-iu)$, $f=(1,1)$, the output $t+u$ varies along $f$ and is constant along $Jf$. Quarter-rotated guarded tests then pass automatically. Conversely a nonconstant frame must vary along at least one of these spanning directions.

## Limits

ARGUED. The test count can be very large. Incompatible witnesses or dependence on another channel's supposedly private digit break the collision construction. This forces exclusions only. The separate [activity test](sign-clocks.md) prevents the all-constant solution.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Wilson weights are positive densities, with no exact requirement of one preimage. Test whether collisions are forbidden or merely reweighted.
- Connected single-polyomino undecidability (2026-12-26). ARGUED, untested. Finite logical constraints could survive a change of packing, but a connected geometric implementation is missing.
