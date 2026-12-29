---
name: Charging split rows to gaps in ordered tags
does: Upgrades a per-row subsequence deficit to an unrestricted global deficit without adding delimiter blocks.
use_when: Matches respect child labels but may cross any number of row boundaries.
kind: bound
field: Combinatorics of words
status: proved
checked: Codex checked the smallest possible gap and solved the loss inequality
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Circle-Obstructions-Binary-Codes-and-Histogram-Embeddings-for-Edit-Distance-September-27-2026/paper.pdf §2, Charging split tagged rows and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tree-Constructions-for-the-l1-Distortion-of-Binary-Edit-Distance-September-27-2026/paper.pdf §2, Rows with ordered tags
found: 2026-12-26
---

## Statement

**PROVED.** Two words each have $R\ge1$ rows with $t\ge2$ blocks of length $L\ge1$ in fixed order, with disjoint alphabets for distinct block indices within a row, reused across rows. All sizes are integers. Fix any strictly increasing equal-symbol matching and let $E$ be the unmatched count on either side, $N=RtL$. If every source row matched into at most one target row loses at least $AtL$ source positions, $0\le A\le1$, then
\[
E\ge AN/(1+tA/(t-1)).
\]
In particular, if every row pair has sum of corresponding block deficits at least $d\le(t-1)L$ (deficit is length minus longest common subsequence length), then $E\ge Rd/2$.

## Why it works

In each split row take two consecutive pairs that change target row. Their target child indices satisfy $i\le j$ by the source order and tags. **CHECKED** a jump of $a\ge1$ rows leaves at least $(at+j-i-1)L\ge(t-1)L$ intervening positions, even with matches at the most favorable endpoints. No other pair can fill that gap and all selected gaps are disjoint. Thus at most $tE/(t-1)$ source positions belong to split rows. The rest lose at least fraction $A$, giving the displayed result.

## Limits

Do not add the target-gap losses to the same-side row losses. Each bounds the same deficit. The corollary uses $A=d/(tL)$, and the denominator is at most two under its extra bound. Without preserved order, jumping from the last to the first child can cost zero.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Flux contractions have neither an increasing matching nor disjoint ordered alphabets.
