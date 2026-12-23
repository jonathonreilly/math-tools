---
name: Moving a split through a quiet filtration interval
does: Find a common cheap level for displacing several branching tests.
use_when: Reusing an old split would divide an error by a tiny joint event probability.
kind: multiscale
field: Spin glasses
status: claimed
checked: 2511 T8 checked the fixed-target shell bound
source: [T5:98–185](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/mezard-parisi-formula.pdf) and [Methods L390–396](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L390-L396), [check C144–145](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L144-L145)
found: 2026-12-19
---

## Statement

For fixed square-integrable Hilbert targets $f_i$, nonnegative weights $w_i$ and $k$ nested filtration steps there is one step $j$ with $\sum_i w_i E\|E_{j+1}f_i-E_j f_i\|^2\le k^{-1}\sum_i w_i E\|f_i-Ef_i\|^2$ for a finite family.

## Why it works

For a tree with $N$ steps and $b<N$ forbidden split levels, an unchanged stretch has length at least $\lceil(N-b)/(b+1)\rceil$. Use it for $k$. For conditional laws supported on rare branches take branch probabilities as the weights, so the averaged bound pays no inverse branch mass. Orthogonality bounds the whole sum. Keep the insertion background fixed for coefficient extraction.

## Limits

This controls one fixed family under one law. Choosing the newly revealed independent sign as target at each step costs one every time.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Try choosing a buffer before cube merging. Changing double-pin tilts invalidate a fixed-law martingale and the estimate alone lacks the inverse-volume rate.
