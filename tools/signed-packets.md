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
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 6 trials. (1) Compose actual normalized mixed force blocks between parallel links. At the first fourth vertex, retain the suffix starting at the earliest last visit among the first three, (5)–(7). Outcome: PROVED exponential contraction in transverse distance divided by $1+\beta$, uniform over returns, path selection and scalar signs. Summing branches here costs their absolute weights. (2) Allow paths to turn between any link directions. A triangle on the same face rotates its undamped two-plane through an irrational angle almost surely. Outcome: FAILED for the supremum over ungrouped paths of arbitrary length. Triangles can match a line in the next plane as accurately as desired, so the supremum equals one. (3) Pair each closed excursion with its reverse before taking norms. Only a simple path of at most three moves sets the phase, then the axes at three distinct faces force loss, (8)–(9). Outcome: PROVED for exact sums with fixed run data at every length. Individual products obey a weaker estimate when their length divided by distance is bounded. The cost of adding different run data must still be paid. (4) Use all four diagonal blocks with the exact gauge term, then average one and two signed turns with weights 3/4 and 1/4. Bound the full signed curvature on slow gradients, the integrated response and the cost of iterating, (18)–(25). Outcome: PROVED including the exact evolving-field diagonal. An upper bound of order one on signed curvature and a positive frequency window do not follow. (5) Split the actual inverse between two corners by the squared derivative of the summed input force. Use two copies of the coefficient space to charge the middle solve, (55)–(58). Outcome: PROVED that the retained covariance requires many genuine turns, repeated curvature defects or many pair readings through at least three orientations. All long terms are grouped by length and the coefficients need not be positive. (6) Sandwich each adjoint rotation between two one-link inverse square roots. Use the mixed derivative sum at both endpoints, then a positive trigonometric polynomial and localization of the omitted part of the inverse square root, (67)–(70). Outcome: PROVED exponential suppression of transported overlaps and an unsmoothed bound on any narrow interval of covariant shift angles for wall responses. The temporal zero angle alone disproves the latter for the neutral photon square. The physical energy of a singlet is not its covariant shift angle. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
