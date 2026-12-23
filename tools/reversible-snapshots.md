---
name: Random access to a reversible tree computation
does: Encodes a long binary-tree computation by a path of locally verifiable snapshots with at most two live nodes per level.
use_when: The full trace is too long to record but each local value is uniquely checkable and the schedule is fixed.
kind: computation-to-proof
field: Computational complexity
status: proved
checked: CHECKED by Codex via completed subtrees and one active call. Lean checked the length formula in LocalChecks.pebbleLength.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000054-nash-hardness-from-lpn/tex/instance.tex#L42-L57 (The walk, pebbling lemma), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000054-nash-hardness-from-lpn/tex/boxes.tex#L25-L30 (The line, credit to Bennett).
found: 2026-12-22
---

## Statement

**CITED** Bennett's reversible recomputation idea. **PROVED** in note 54 for a full binary tree of depth $d\ge0$. A move toggles a pebble on a leaf freely or on an internal node only when both children are pebbled. There is a palindromic schedule taking the empty set to the singleton root in $(4^{d+1}-1)/3$ moves. At each depth there are at most two pebbles and any two there are siblings. The configuration after any given prefix and the next move, if present, can be computed in time polynomial in $d$ from the prefix length in binary.

**CHECKED** snapshot consequence. Give each node a unique legal value, with a local test accepting exactly that value. Suppose a fresh value can be computed from its children, with a separate leaf rule. A snapshot contains its time and exactly the values at pebbled nodes in canonical order. Accept only the prescribed configuration and legal values. Join successive accepted snapshots if the prescribed toggle updates them. Then the accepted graph is a single path. Neighbour computation takes polynomial time in $d$ if labels, tests and update costs do.

## Why it works

**CHECKED.** At a leaf use one toggle. At an internal node with child schedules $L,R$ execute $L,R$, toggle the parent, then execute $R,L$. By induction each child schedule is its own reverse and toggles only its root on net. The children are therefore present at the parent toggle, and reversing does not invalidate any move. During a recursive call the only live nodes outside it at that level or below are at most its sibling at the call's root level. This gives the sibling bound. The length satisfies $T_0=1$, $T_d=4T_{d-1}+1$.

For a requested prefix, replace every completed call by the toggle of its own root. At each level recurse into at most one unfinished call. All indices have at most $2d+1$ bits. Time distinguishes repeated configurations, and uniqueness gives precisely one accepted vertex per time. An erased value can be recomputed in the backward step from children that remained present.

## Limits

**CHECKED.** The traversal itself is exponentially long. Without a unique locally testable value, checking only the visible nodes can admit spurious paths. A predicate that accepts two values at a leaf already breaks uniqueness. Merely knowing a deterministic forward recurrence does not supply the tests. The source's later complexity reductions were not checked.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A finite interval computation on a binary subdivision might use the schedule to replay local arithmetic within memory. Enclosures are generally nonunique and this supplies neither unique tests nor a cutoff-uniform estimate.
- **Reversible pebbling (2026-12-22) · ARGUED, untested.** Use as a random-access baseline for time–space tradeoffs on trees. Shared children in a directed acyclic graph invalidate the disjoint-subtree parity argument.
