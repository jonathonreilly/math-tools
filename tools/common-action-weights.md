---
name: Common action weights for pairwise amortization
does: Certify one deterministic online decision by summing finite potential inequalities with shared action weights.
use_when: The costs separate over pairs but their individually optimal actions conflict.
kind: computation-to-proof
field: Online algorithms
status: proved
checked: Codex derived the pair transitions and kernel-checked all 98 local inequalities and closure in Lean
source: https://hexagonmath.org/2612.08021v1 §2 pair optimum and §4 two-marker rule, action and potential tables
found: 2026-12-26
---

## Statement

**PROVED** Suppose each request has the same finite set of feasible actions \(i\) across all affected components \(j\). The cost is additive. Unaffected components retain their states at zero cost. Suppose nonnegative local potentials start at zero and there is an action-independent benchmark increment \(d_j\) per affected component with \(\sum_{\rm steps,j}d_j\le{\rm OPT}\). If a single probability vector \(w\) at this request satisfies
\[
 \sum_i w_i(c_{ji}+\Phi_j(s'_{ji}))\le \Phi_j(s_j)+R d_j
\]
for **every** affected component, deterministic minimization of the summed cost plus new potential gives total cost at most \(R\,{\rm OPT}\).

**PROVED** Instantiation with \(R=32297/10000\). Fix a finite list of distinct items and an initial order. Each request pays the number of preceding items. Each adjacent exchange costs one, including any initial rearrangements by the offline player. No insertions or deletions. Break ties deterministically.

1. For each pair keep the minimal offline costs of ending in the two orders. Initially these are \(0,1\) in current and reversed order. Add one to the entry with the requested item second, then cap both entries at the new minimum plus one. The preference is the cheaper order or a tie. A request moves the preference one step toward the requester on the three-state line. The minimum increases by \(d=1\) exactly when the opponent was preferred.
2. Give each item two free markers immediately before it and bit 1. In projections onto a pair, order an owner's objects as marker 1, marker 2, item. Name the owner of the first object \(a\), the other \(b\). Write \(0,m,x\) for the counts of opposing objects preceding the three objects of \(a\). A pair's table key is \(mx\), preference \(a\) or tie, and bits of \(a,b\). Entries are \(10000\Phi\). A dot means unused.

```
mx  pref    00     01     10     11
00   a      3      0      3      0
33   =  22497  22494  21707  21713
03   a  21605  21602  20003  20000
03   =  21606  21610      ·      ·
11   a  19106  21595  19566  22028
11   =  37555  38048  39514  40169
22   a  21481      ·  21968      ·
22   =  38151  50121  40297  44772
01   a  19642  22118  31756  33225
01   =  39426  40076      ·      ·
02   a  22055  28080  37836  55666
02   =  40205  41659      ·      ·
13   a      ·      ·  22887  23247
13   =      ·      ·  22887  23247
23   a      ·      ·  23241      ·
23   =      ·      ·  23241  26198
12   a      ·      ·      ·  26515
12   =      ·      ·      ·  55011
```

3. For the requested item write \(F,P,Q,S\) for front, old first marker, old second marker, stay. Its first marker always goes to \(F\). Triples below give item destination, second marker destination, new bit. The weights in the last column are divided by 10000. Tied objects are restored to marker order.

| Old bit | Action 1 | Action 2 | Action 3 | Weights |
|---|---|---|---|---|
|0| \(S,P,1\) | \(P,P,0\) | \(Q,P,1\) | 1602, 7506, 892 |
|1| \(P,F,0\) | \(P,P,0\) | \(Q,F,0\) | 779, 7753, 1468 |

Choose the action minimizing swaps plus new pair potentials. In the requester's coordinates let \(h,m',x'\) be the three opposing counts. For requester \(b\) these equal the numbers of entries of \((0,m,x)\) strictly less than \(j\), for \(j=1,2,3\) respectively. Destinations \(F,P,Q,S\) correspond to counts \(0,h,m',x'\). Rename the requester first after moving. It is now preferred unless \(d=1\), in which case there is a tie. The pair costs one for \(x'=3\) and one more if also the new item count is below 3.

## Why it works

**CHECKED** Each offline swap crosses exactly one pair and each access decomposes into inversions against the requester. Independent pair optima therefore lower bound the offline cost. Projecting a move onto any affected pair preserves the old destination counts. For each bit the weights are common to all opponents. Sum before minimizing, bound the minimum by that mean, then telescope.

**CHECKED** I encoded the counts directly from the move rules, taking potential values from the typeset table. The [Lean file](../work/2026-12-26/b13/ListCheck.lean) checks length 49, zero start, all three successor lookups for both requests in every row, weight sums and scaled integer inequalities. Kernel report lists no axiom dependencies.

## Limits

A different distribution per opponent would invalidate the summation. Closure suffices, so I did not prove every row reachable. The mapping from arbitrary lists to the finite model and the global summation here are hand arguments. **CITED** §5 reports a separate formalization by the authors, which I did not replay.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No discrete family of moves with a common action law and an additive lower certificate for the torus defect is apparent. No direct use.
- **ARGUED** Deterministic ratio 3 for uniform list update (§6). Replace 32297 by 30000 in the inequalities and optimize the potentials at fixed weights first. Failure there rules out those weights alone. The printed initial request to the second item already exceeds 3 with the present potentials.
