---
name: Cochain packing with elimination on saturated faces
does: Certify the first possible order and uniqueness of a signed surface contribution.
use_when: Center symmetry forces a prescribed boundary modulo a prime.
kind: counting
field: Combinatorial topology
status: proved
checked: Scan author checked the final Haar integral. Formal checks reported by source only
source: Hexagon 2612.04204v1 [Toru Tanaka, SU(3) counterexample, Theorems 1.1–1.2, Corollary 1.3 and §§3–6](https://hexagonmath.org/pdf/2612.04204v1) [formal sources](https://github.com/tomato414941/truth-mines/tree/cb35aea8a2a25887671714e399bb1ad3704d13ca/TruthMines/YangMills4DSU3Griffiths) [2026-12-19 L230–246](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L230-L246)
found: 2026-12-19
---

## Statement

Given $\partial S=b$ over $\mathbb F_p$, choose edge cochains $u_i$ pairing nontrivially with $b$ and weights $w_i\ge0$. If each face lies in supports of $\delta u_i$ of total weight at most $L>0$, any filling counted with repetitions costs at least $\sum w_i/L$. At equality faces are distinct and saturated. Solve the difference from a proposed optimum on just those faces and reject every nonzero free assignment costing more.

## Why it works

Each pairing forces a hit. Count weighted hits against support size and then against multiplicity. In the SU(3) witness 176 tests give $672/12=56$, then 98 pivots on 100 faces leave eight nonzero alternatives costing at least 58.

## Limits

Tied supports require summing signed coefficients. A finite patch certificate needs a separate torus reduction.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked as a sign obstruction in SU(3). A simple length-62 loop at each fixed side $M\ge63$ has normalized expectation $-\beta^{56}/(9\cdot18^{56})+O_M(\beta^{57})$, with $\int\operatorname{tr}g\operatorname{tr}(g^2)dg=1-2$. Open for a specified SU(2) marked covariance using mod two.
