---
name: Routing leaves into parity tests that omit their own bit
does: Encode a circuit-defined boundary bijectively by a polynomial-size XOR of shallow formulas.
use_when: A reduction needs parity witnesses and must leave one input unread in each local test.
kind: construction
field: Computational complexity
status: proved
checked: Codex checked path endpoints, partial record validation and the formula depth by hand. The graph gadgets were not exhaustively audited.
source: https://arxiv.org/pdf/2612.36592v1 §2.2 p. 4, Lemma 1
found: 2026-12-28
---

## Statement

PROVED. A finite simple undirected graph on binary strings of length \(n\ge1\) is given by a polynomial-size neighbour circuit of maximum degree two. In polynomial time construct \(d\) polynomial-size Boolean formulas \(b_i\) in all but variable \(x_i\) and polynomial-time inverse bijections between leaves and
\[
 \{x\in\{0,1\}^d:\ \bigoplus_i b_i(x_{-i})=1\}.
\]
Use unique topologically ordered evaluation records \(R(v)\) containing the input and all gate values of a bounded fan-in circuit, checking reciprocal neighbours and suppressing duplicates and loops. With record length \(M\), take \(d=3M\).

## Why it works

For each incidence \((v,e)\), write the ordered pair \(B_e\) of endpoint records from left to right into a blank second field, then erase the first field \(R(v)\) from left to right. Skip unchanged bits. CHECKED in the symmetric difference, internal visits contribute twice and the common endpoint \((0,B_e)\) occurs twice. Only \((R(v),0)\) of odd degree remain. A direction-\(i\) cube edge is specified by all other bits. During writing the unchanged first field reveals at most two candidate neighbours. Append a one at the missing position to the visible prefix, check every gate against its earlier entries, and require a zero suffix. During erasure validate the complete second field and try both endpoints with zero prefix, erased bit one and matching suffix. Balanced conjunctions and comparisons give logarithmic depth, which expands to polynomial formula size.

## Limits

The partial-prefix check avoids evaluating a deep circuit on the unknown neighbour. At higher degree the boundary represents odd vertices, not necessarily leaves. The encoding alone does not prevent extra endpoints in a Hamiltonian path gadget.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Mod-two cancellation lacks the magnitudes and signs needed to control a thermal trace.
