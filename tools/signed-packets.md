---
name: Sign-robust cancellation in ordered products
does: Forces a fixed norm loss in each stretch containing a rotation or a change of reflection axis.
use_when: Random noncommuting increments are independent in groups and an arbitrary real sign can depend on each group.
kind: decay-and-gaps
field: Pseudorandomness and representation theory
status: proved
checked: CHECKED by Codex — support induction, both sign choices and projector overlaps
source: https://hexagonmath.org/2612.09721v2 §2 Freezing pure words and §3 Contraction from many features
found: 2026-12-28
---

## Statement

PROVED. In the standard real plane representation of $S_3$, form an ordered word of independent letters each equally likely to be identity or a prescribed element. Partition into consecutive packets. Multiply each packet matrix by a sign depending arbitrarily on the bits of that packet. Fix all external data first. If there are $m$ disjoint stretches of whole packets each containing an available nontrivial rotation or reflections in two different axes, the operator norm of the mean product is at most $(127/128)^m$.

PROVED general ingredient. For independent factors in a group of size $N$, each positive atom at least $a$, every attainable product has probability at least $a^{N-1}$, regardless of length.

## Why it works

CHECKED. The product support is a union of translates. Without growth all translates coincide, so no minimum mass is lost. Growth costs at most a factor $a$ and happens at most $N-1$ times. Hence identity and any selected letter in a packet each have mass at least $1/32$. Two attainable values with relative rotation through $120^\circ$ have signed sum of norm at most $\sqrt3$. Conditional sign means lie in $[-1,1]$, so convexity gives loss $(2-\sqrt3)/32>1/128$.

Otherwise a nonconstant packet averages to $a'I+b'R$ with $|a'|,|b'|\le1/2$ by fair parity. Its two eigenprojector coefficients have absolute sum at most one. Consecutive distinct axes, ignoring scalar packets, have every eigenline overlap at most $\sqrt3/2$. Multiply in order using independence.

## Limits

A global sign need not factor. Infinite compact groups have no such atom bound. In higher dimension check the largest overlap on all surviving subspaces. The conversion from arbitrary branching programs and the full generator analysis were not rechecked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open. Test two independently randomized, parallel-transported adjoint increments for a uniform angular separation and a nonvanishing probability of appreciable rotation at fixed physical scale. A common invariant direction, central increments, or dependence across the cut kills the estimate. For a different implementation using continuous increments see [spin-memory](spin-memory.md).
