---
name: Alternating cycles for incompatible pair budgets
does: Produce either an infeasibility witness or explicit rational weights for two kinds of pair inequalities.
use_when: Variables appear only in pair sums with one common threshold and a strict lower or weak upper sign.
kind: counterexample
field: Combinatorics of mapping class obstructions
status: proved
checked: Codex checked repeated vertices, the reconstruction margin and the empty system.
source: [A nine-vertex obstruction to preserving loxodromics in mapping class groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.pdf) · §7 Proposition 7.1 p. 11, applied in §5
found: 2026-12-29
---

## Statement

PROVED. On a finite set of $m$ variables require $s_i+s_j>1$ on red pairs and $s_i+s_j\le1$ on blue pairs. Real feasibility is equivalent to absence of a nonempty even closed walk alternating colours cyclically, with repeated vertices permitted. A feasible solution can be taken in $[0,1]$ with denominators dividing $2m$ when $m>0$.

## Why it works

CHECKED. An alternating walk charges each occurrence equally on both sides. Summing gives incompatible strict and weak bounds. Conversely delete vertices missing a colour among surviving neighbours. If deletion stops early, continue alternately in the remaining graph. Repeating the same vertex with the same next colour gives the walk, of length at most $2m$ if stopped at first repetition. If all are deleted assign the $j$th removed vertex
$$s_j=\tfrac12\ \pm\frac{m-j+1}{2m}$$
with plus if it still has a red neighbour and minus otherwise. In any constrained pair the earlier endpoint has larger absolute displacement and dictates the correct sign, with margin at least $1/(2m)$. For no variables take the empty assignment.

## Limits

A repeated vertex with opposite next colour is insufficient. Unequal thresholds or side constraints need separate analysis. I did not verify the claim on smallest defining graphs. In the paper the variables are scores of graph edges, red pairs come from dominating induced paths and blue pairs from induced disjoint edges.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, untested as a diagnostic only. In a proposed allocation of a common error budget to overlapping blocks, derive the strict and weak pair demands before fitting constants. An alternating walk kills that allocation. No such necessary constraints have been obtained for the Wilson trace.
