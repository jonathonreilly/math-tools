---
name: Distinguishing histories by named deletions
does: Compute the exact extra state count needed for posterior revision inside one current posterior class.
use_when: A compressed statistic answers every present query but updates name a source without providing its old value.
kind: counterexample
field: Statistical decision theory
status: proved
checked: Codex checked cancellation, the state count and minimax loss in the six-vertex example
source: https://hexagonmath.org/2612.05890v1 §5, withdrawal and posterior distinctions, and appendix on corrections
found: 2026-12-22
---

## Statement

PROVED. On a finite hidden space with strictly positive posterior $p$ given by prior times positive likelihood factors indexed by names, consider histories with the same $p$ and the same names. If a query supplies only name $j$ and deletes its factor, two histories yield identical revised posteriors for every query iff for each $j$ their factors agree up to a positive scalar. For a binary hypothesis with fixed prior odds $O_0>0$, $n$ public names, exactly $k$ plus reports and likelihood ratios $r^{\pm1}$, $r>1$, a deterministic reader without external access needs and can use exactly $\binom nk$ states on this common posterior for a single arbitrary deletion.

## Why it works

CHECKED. The posterior after deleting $j$ is proportional to $p/L_j$. Positivity permits cancellation. Odds $O_0r^{2k-n}$ lose a factor $r$ or $1/r$ according to that name. Distinct positive subsets differ at some name. Use their enumeration for sufficiency.

PROVED example. With a uniform perfect matching on six vertices, two opposite reports of ratio four on the same edge cancel. Swapping their names changes the surviving edge probability after one named deletion from $1/2$ to $1/17$ (prior odds $1/4$). For a triple earning three per crossing edge and one per included member of a specified triple containing both endpoints, the best separating triple's advantage is $5p_e-2$. CHECKED. Conditional crossing-count advantages are $4/3$ if the edge is present and $-1/3$ otherwise, with one reward lost. Equating losses $(1-z)/2$ and $29z/17$ for separation probability $z$ gives minimax regret $29/75$.

## Limits

The request must omit the old likelihood. The matching simulation and search benchmarks were empirical, not replayed here. The theorem concerns exact revision under the stipulated model.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open as a diagnostic. Test a blocked action claimed to support arbitrary seam removal. Split one positive action factor into two opposite tilts and interchange their names. If this preserves all retained data but changes the deletion, a factor attribution is missing. This does not refute a scheme restricted to fixed Wilson factors.
