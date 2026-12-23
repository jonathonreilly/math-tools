---
name: Preserving disagreements to orient every cube face
does: Certify an acyclic unique-sink orientation from the histories of a target-writing procedure.
use_when: Later assignments reuse coordinates and must preserve the first distinction between two inputs.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex by hand, checked both divergence cases and the per-face count
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000168-unique-sink-query-lower-bound/tex/sinks.tex#L5-L51 (Witness and comparison lemmas. Run in construction.tex lines 32–60)
found: 2026-12-22
---

## Statement

PROVED. On a binary cube give each vertex $v$ a totally ordered history $s(v)$ and a target $t(v)$ determined by that history. Suppose whenever $s(v)<s(u)$ some coordinate satisfies $t_i(v)=t_i(u)=u_i\ne v_i$. Declare direction $i$ outgoing at $v$ if $v_i\ne t_i(v)$. This consistently orients the edges, is acyclic and gives exactly one sink on every face.

A sufficient rule to obtain the premise uses deterministic writes to a common vector $z$. Histories are prefix-free and record all branch choices. Test whether a set has at least $h\ge1$ disagreements with the input. On yes (bit 0) protect a subset with at least $h$ such disagreements. On no (bit 1) freeze the tested set forever. A write changing $C$ succeeds (bit 0) exactly when every protected set still has at least $h$ disagreements outside $C$, then subtract $C$ from each. Otherwise refuse (bit 1) and halt. The target is final $z$.

## Why it works

CHECKED. At a separating test the earlier run retains at least $h$ old disagreements on positions never changed, the later has fewer there. At a separating write use the remainder of the set causing refusal. It is light in the halted run and protected in the other. Either way one retained position supplies the required equality. Deferred protection works if no interim write touches the set.

For equal histories choose any differing coordinate. Hence on a face every pair has different internal outgoing sets. These exhaust all subsets, including the empty one once. On each directed step history increases or stays fixed with one fewer target disagreement.

## Limits

For the sufficient rule every write preserving all protected counts must succeed, and decisions must depend only on recorded history and the stated checks. A threshold on the entire current configuration need not retain the original disagreements. I did not verify the optimal asymptotics of the construction.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. The cube ordering certifies termination without giving any spectral or mixing rate.
- Unique-sink search and the Hirsch-type complexity of pivot rules (2026-12-22) — ARGUED, open. Test whether protected orientations are realizable by the geometric class of interest before transferring a query lower bound.
