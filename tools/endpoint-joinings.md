---
name: Stationary joinings invisible on shorter windows
does: Build exponentially many separated joint block laws with identical independent marginals in each row.
use_when: Tests see single histories or short windows but the quantity of interest pairs long histories.
kind: counterexample
field: Ergodic theory
status: proved
checked: CHECKED by Codex by conditioning on phase and counting disagreeing cells
source: https://hexagonmath.org/2612.08364v1 · §8, paired word construction in the emergence theorem
found: 2026-12-26
---

## Statement

PROVED. Take odd $k\ge3$, block length $n\ge2$ and $0<a<1/2$. There are $2^b$ stationary laws of two k-letter sequences, $b=k^{2(n-2)}((k-1)/2)^4$. Each row is uniform Bernoulli, each paired window shorter than n is uniform, and entropy rate in nats is at least $2\log k-\log(1+a)/n$. Laws with sign strings at Hamming distance H have n-window total variation $16aH/(nk^{2n})$.

## Why it works

Pair all but one letter. Fix the interiors of the two words and a letter pair at each of their four endpoints. Put $\psi$ equal to a freely chosen sign times the product of the four within-pair signs on these 16 cells, zero on uncovered cells. Concatenate independent blocks of mass $k^{-2n}(1+a\psi)$ and randomize the origin uniformly modulo n.

CHECKED. Summing out any endpoint kills the perturbation. A crossing window sees independent uniform pieces. Only one phase in n sees the intact block, giving the factor $1/n$. Each changed cell contributes $a/(nk^{2n})$ to total variation. Conditional entropy given the phase is bounded below using the largest block atom.

## Limits

Short windows means contiguous windows. One-window separation decays like 1/n. I did not verify the smooth realization by separated tangencies or its derivative estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Use as a negative control for deriving slab independence from agreement on short probes. Worked for unrestricted stationary rows. Require reflection positivity and Wilson consistency before using this to reject a gauge-theory inference. The example itself supplies neither.
