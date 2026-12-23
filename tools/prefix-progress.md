---
name: Measuring hidden progress by visible prefix changes
does: Certify a decrease in total distance to unknown canonical records even with a few worsening edits.
use_when: Checking a proposed local improvement is easier than finding the minimum feasible value.
kind: computation-to-proof
field: Combinatorial verification
status: proved
checked: Codex by hand, checked the count of tight positions and the error budget
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000158-range-avoidance-ma-oracle/tex/root.tex#L72-L95 (Sizes and distances, and lines 188–215 on the potential)
found: 2026-12-22
---

## Statement

PROVED. At each of finitely many sites fix a nonempty feasible set of binary strings of length $N\ge1$ and let $x^*$ be its lexicographic minimum. With $B=N+1$ define $d(x,y)=B$ for infeasible $x$, else $N$ minus common prefix length. Assume $\Phi=\sum d(x,x^*)\le U$. A good change replaces an infeasible string or decreases a feasible string, always ending feasible. Put $\epsilon=1/(10B)$. If the sum $\Gamma$ of $d(x,x')$ over good changes is at least $(1-3\epsilon)U$ and there are at most $\epsilon U/B$ other changed sites, then $\Phi'\le(1-3\epsilon)U$.

## Why it works

CHECKED. For $x^*\le x'<x$ the first altered bit cannot precede the first disagreement with $x^*$. Equality fixes that bit. Thus good changes cost at most the old distance, never raise it, and lower it by at least one on equality, also for infeasible starts. At least $\Gamma/B\ge7\epsilon U$ sites change in the good direction. The total integer slack is at most $\Phi-\Gamma\le3\epsilon U$, hence at least $4\epsilon U$ tight changes and at most $\epsilon U$ damage.

## Limits

The sets must stay fixed during a round. A mere count of lexicographic decreases fails because the wrong prefix can persist. The probabilistic checks for the two premises are separate.

## Tried on

- Yang–Mills (2026-12-22) — No direct estimate. For proof maintenance only, test whether local certificate repairs leave all other feasibility predicates unchanged. Shared dependencies generally prevent that.
