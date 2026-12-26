---
name: First returns after deleting inert singletons
does: Reduces a growing partition dynamics to a fixed graph with affine cycle lengths.
use_when: A large pile sheds one singleton per step until it reaches a bounded interaction range.
kind: local-to-global
field: Discrete dynamics
status: proved
checked: Codex — derived a sufficient cutoff and telescoped the exact return times
source: https://hexagonmath.org/2612.08323v1 §§2 and 5, one round and eventual affine lengths
found: 2026-12-26
---

## Statement

PROVED, with a conservative cutoff. Fix an integer \(d\ge0\). From a partition of \(n\) with largest pile \(L\), subtract one from each pile of size at least \(L-d\), collect the removed cards into one pile, discard zeros and sort. For \(n\ge(d+1)(d+2)+2d\) all cycles correspond bijectively to cycles of the following finite map on partitions \(C\) having at most \(d+2\) parts, each between 2 and \(d+1\), including the empty partition.

Form \(K\) by decrementing parts of \(C\) and deleting ones. If empty, output the nonsingleton part of the partition \((d+1)\). Otherwise append the pile \(d+\max K\) to \(K\), run the move discarding singletons after each step until the maximum is at most \(d+1\), and output that core. A core cycle \(C_1,\ldots,C_p\) gives length \(pn-\sum |C_i|\), with \(|C|\) the number of cards.

## Why it works

CHECKED. Call a state short when \(L\le d+1\). Every tall step increases pile count by one so cycles visit short states. A short state with a predecessor has at most \(d+2\) nonsingletons. A short predecessor had at most \(d+1\) piles or its new pile would be too big. A tall predecessor had maximum \(d+2\), hence selected every nonsingleton and at most \(d+1\) of them.

Pad a core with ones to mass \(n\). Its pile count \(N=n-|C|+\#C\) exceeds or equals \(2d\). The first move creates a pile of size \(N\). Only it shrinks until reaching \(d+\max K\), or \(d+1\) for empty \(K\). Tall steps ignore ones. After the first move the count is \(\#C+1\), so reaching the next core \(C'\) takes \(n-|C'|+\#C'-\#C\) steps in total. Sum around a cycle.

CHECKED by [finite enumeration](../work/2026-12-26/b02/examples.py). For \(0\le d\le3\) and the first three admissible deck sizes for each \(d\), full partition dynamics and the core graph gave identical cycle length multisets across 12 graphs with 10,181 full states in total. See the log.

## Limits

The graph still grows with \(d\). I did not verify the sharper thresholds or machine classifications.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. One discarded small representation that can fuse back into an active one already destroys exact inertness.
