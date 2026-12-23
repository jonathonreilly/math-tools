---
name: Band exclusion by squared changes and exits
does: Give one frequency deficit for every positive compact band.
use_when: Large changes can be counted and long almost-flat stretches separately excluded.
kind: decay-and-gaps
field: Asymptotic analysis
status: proved
checked: 2511 B4–B7 checked implication and examples, Lean checked telescoping only
source: [Methods L433–444](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L433-L444) and [check C113–119](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L113-L119), [check C210–224](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L210-L224)
found: 2026-12-19
---

## Statement

For $C_j\ge0$ let $Y_j=C_j/(1+C_j)$ and $R_j=Y_j-Y_{j+1}$. Assume $\liminf J^{-1}\sum_{j<J}Y_{j+1}R_j\ge0$. Suppose one $\delta>0$ works for every $0<l<M$, with some $k,\epsilon>0$ depending on the band, so at most $(1-\delta)J$ starts on every sufficiently long prefix have $C_j\in[l,M]$ and $\max_{i<k}|R_{j+i}|<\epsilon$. Then every such band's upper prefix frequency is at most $1-\delta$.

## Why it works

Twice the weighted sum equals $Y_0^2-Y_J^2-\sum R_j^2$. Thus starts with an exit number at most $k\epsilon^{-2}\sum_{j<J+k}R_j^2=o(J)$.

## Limits

Constant positive profiles pass the sign but fail the exit premise. Alternating $1/j,j$ escapes every band while failing the sign.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. The check found no separation from radiative controls except the unproved exit premise. Gauge observations can also miss a decoupled free spectator.
