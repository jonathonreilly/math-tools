---
name: Two-ended reveal for legal transpositions
does: Control mixing on a constrained path space via the entropy of completions.
use_when: Both ends constrain legal updates and the center has more slack.
kind: decay-and-gaps
field: Markov chains
status: proved
checked: none
source: [arXiv 2612.13484](https://arxiv.org/abs/2612.13484) Thm 1.1 and §§3–4, [2026-12-09 L25–29](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-09-luna.md#L25-L29)
found: 2026-12-09
---

## Statement

On balanced words of $n$ up and $n$ down steps with nonnegative partial height, pick an unordered pair of distinct positions uniformly and interchange their letters, holding on illegal outcomes. Worst-start total variation mixing to $1/4$ of uniform takes at most $Cn\log(en)$ for $n\ge2$, and at least $(1/2-\epsilon)n\log n$ for every fixed $\epsilon>0$ and sufficiently large $n$.

## Why it works

Expose both ends, charge conditional entropy to swaps within completion cliques, then use the middle segment and a gap estimate after warming up.

## Limits

The rate counts attempted swaps including holds. Legal-completion counts cannot be replaced by unrestricted binomial counts.

## Tried on

- Yang–Mills mass gap (2026-12-09): Open. Construct conditional Wilson moves and test their middle-block gap uniformly. The finite path geometry supplies neither.
