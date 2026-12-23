---
name: Threshold counting with reusable batches
does: Forces an exit from a finite array of positions using only monotone threshold statements about occupancy.
use_when: Conflicting labels can move forward but tracking every assignment would exhaust the proof size.
kind: logic
field: Combinatorics and proof complexity
status: proved
checked: CHECKED by Codex by a threshold invariant and a separate bound on the number of batches. The specialized proof-system cost was not checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000050-key-agreement-from-composable-keys/tex/counting.tex#L19-L23 (counting idea), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000050-key-agreement-from-composable-keys/tex/counting.tex#L58-L79 (counting lemma).
found: 2026-12-22
---

## Statement

**PROVED** in note 50 for a triangular array with $n\ge5$, spots $4\le p<q\le n$ and capacity $C=\binom{n-3}{2}$. There are at least $b=n-3$ active inputs per batch. A shift drops at most $d=n-4$ occupied spots. Each batch either reaches an exit or increases the count after shifting by at least one.

**CHECKED** abstract version. Write $T_k(Y)$ for at least $k$ of $C$ occupancy predicates $Y$ holding, with $T_0$ true and $T_{C+1}$ false. Assume a reusable batch of $m$ candidate inputs, with at least $b$ active, $0\le d<b\le C$, and an exit predicate $E$. In a batch the occupancy lists are $Y_0,\ldots,Y_m$.

1. Each update preserves existing lower bounds on occupancy unless $E$ holds.
2. Every active input establishes $E$ or reaches a destination in a finite acyclic order. Reaching a destination makes its position occupied in the new list. If it was occupied in the old list, the input can instead advance strictly in that order or establish $E$. For this rule, occupancy of the other positions must persist individually through the update.
3. The end of a batch with $k$ occupied spots implies $E$ or at least $\max(0,k-d)$ spots for the next batch. The active-input premise can be used again.

Then $E$ follows within $\lfloor(C-b)/(b-d)\rfloor+2$ batches. The reasoning needs only positive disjunctions, conjunctions and thresholds over individual sites.

## Why it works

**CHECKED.** At a destination $s$ use
\[
 T_k(Y)\ \Longrightarrow\ Y(s)\ \lor\ T_k(Y\text{ with }s\text{ removed}).
\]
The first branch advances. In the second, adding the new occurrence at $s$ gives $k+1$, even if $s$ was also true before. Eliminate destinations in reverse acyclic order. No negated occupancy predicate is needed.

Starting at level $k$, after processing $i$ candidates keep the disjunction of $E$ and, over $0\le j\le b$,
\[
 T_j(\text{active inputs after }i)\ \land\ T_{k+b-j}(Y_i).
\]
Removing the next candidate from the first threshold either preserves $j$ or supplies an active input and reduces $j$ by one. In the latter case the new occupied position compensates for the loss. Identical states merge. Only $j=0$ survives at the end. After $r$ completed shifts the starting count is at least $r(b-d)$ unless the exit occurred. The next batch forces the exit once $r(b-d)+b>C$.

**PROVED** source implementation uses the stronger occupancy predicate that also remembers a witness lower in the same column. Thus shifting a row preserves the reason why a new input can advance. Counting occupied columns alone would lose that reason.

## Limits

**CHECKED.** A repeated batch must remain valid after shifting. A capped count with $d=b$ can repeat indefinitely. The proof bounds the number of threshold states at an update by $b+1$, with additional cases for destinations. It does not bound the cost of proving the local implications in a particular formal system.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A defect propagation scheme would need a positive surplus after each scale change and a common finite capacity. Cancellation of a previously counted defect violates persistence. A growing capacity also spoils the uniform step bound.
- **Proof complexity of pigeonhole principles (2026-12-22) · ARGUED, untested.** Try this where only local collisions imply progress. Check first that the available threshold calculus supports removing a designated position and copying the initial premise.
