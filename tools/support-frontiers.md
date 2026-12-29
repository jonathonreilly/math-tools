---
name: Projected antichains for support queries
does: Retain exactly the Pareto fronts needed to update possible and exact support after arbitrary capped additive transitions.
use_when: An ordinary Pareto minimum forgets whether a coordinate was ever positive.
kind: logic
field: Partial-information games
status: proved
checked: CHECKED by the reader, the commuting update, one-step separator and the cap check before projection.
source: https://arxiv.org/pdf/2612.40230 §5, Theorem 3, pp. 6–8 and §7, Theorem 6, p. 20
found: 2026-12-26
---

## Statement

**PROVED** A belief gives sets $B_s\subset\prod_{i=1}^m\{0,\ldots,K_i\}$ at finitely many states. Edges selected by action and observation take $s$ to $t$ and add a fixed nonnegative integral $c$, enabled exactly when $u+c\le K$ coordinatewise. Take a downward-closed family $\mathcal F$ of subsets containing $\emptyset$. Store
\[
M_I(s)=\min_{\le}\{u_{-I}:u\in B_s,\ u_i>0\ (i\in I)\},\quad I\in\mathcal F,
\]
where all minimal vectors are retained. These determine after every word whether some support contains $I$ (nonempty front) or equals $I$ (front contains zero). For beliefs on nonterminal states, differing summaries can be separated by one such containment query, including feasibility, if one may choose a contract with at least two observation labels and unrestricted capped costs.

## Why it works

**CHECKED** For edge $c$ and desired $I$ use the stored front for $J=\{i\in I:c_i=0\}$. Check $p+c_{-J}\le K_{-J}$ for $p\in M_J(s)$ before dropping the newly positive coordinates $I\setminus J$. Unite incoming projected sums and minimize. On $J$ nothing changes. Every output has a witness, and any actual feasible predecessor has a minimal predecessor below it outside $J$.

For distinct fronts choose $p$ on one side with no vector below it on the other. Emit a special observation only from that state with cost zero on $I$ and $K_{-I}-p$ elsewhere. Add zero-cost loops with a different observation everywhere. A surviving support containing $I$ separates the beliefs.

## Limits

This is minimal over all such contracts. An individual graph can admit more compression. The method drops multiplicities and fails for lower-budget guards. I did not check the complexity reductions.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Possible pruning for supports of a positive expansion only. Two configurations with the same support and different weights already defeat any pressure reconstruction from this summary. No direct use seen.
