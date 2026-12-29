---
name: Support descent with unused operations
does: Consume only a vanishing subproduct to lower the dimension of the base image of an arbitrary cycle.
use_when: Successive localization produces multipliers without any symmetry or product structure.
kind: local-to-global
field: Operational Chow theory
status: proved
checked: Codex checked the codimension loss on adding a section, the two bridge signs and the dimension termination argument.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-high-arity-counterexample-to-Pixton-completeness-in-Chow-September-24-2026/paper.pdf §7 triple exceptional cancellation and §8 support advancement and color budget
found: 2026-12-26
---

## Statement

**PROVED.** Work with rational Chow groups on the proper cut charts of 053. A chart parametrizes stable curves cut along specified nodes, with a compact base parametrizing their heavy components and flags, and additional light markings. Its smooth-core open consists of smooth components. The needed chart properties are proper coverage of boundary preimages by refined charts, finite heavy gluing and compatibility of the remaining operations with pullback. Let a cycle multiplier have base image in an irreducible closed $Z$ meeting the open generically. Let $L$ be a subproduct of active operational classes, each on its own marked slots. Suppose over a smooth test base $S$ proper and generically finite surjective over the open part of $Z$, the pullback of $L$ is zero as an operation off a closed base set of codimension at least $a\ge1$.

After applying $L$ one can write the result as a sum of cycles with base images of dimension at most $\dim Z-a$ on the open, plus terms over its boundary with strictly smaller base image on refined charts. All unused factors remain available. Replacing $S$ by a smooth proper relative curve over it to obtain a section changes the first bound to $\dim Z+1-a$. This costs one unit of codimension.

## Why it works

**CHECKED.** A proper surjection lifts an integral cycle up to generic degree by closing a closed point of its generic fibre. Thus even the curve base change allows a rational lift. Apply $L$ there. Localization leaves cycles over the exceptional set, and proper pushforward with the projection formula gives the dimension bound. Closure can introduce terms only over the boundary. With signed coinvariants, expand the active classes into shuffles of signed averages *before* capping. No permutation of the multiplier is needed. Starting in dimension $3g-3$, strict descent ends by step $3g-2$ if there are always enough unused factors.

**PROVED — Making a reusable factor.** For three light marks use coincidence minus half the normalized class of a two-node bridge carrying them, plus half the sum over inherited heavy marks $p$ of the tail divisor carrying $p$ and the three lights times its cotangent class $\psi_p$. **CHECKED.** On the exceptional chain surface the total exceptional divisor squares to 1. Coincidence contributes 1. Two moving normal lines at a new cut give $\psi_0\psi_\infty$ of integral 2 by the genus-zero string rule. An inherited tail gives $-\psi_0\psi_\infty$ instead. Both corrections leave zero. This removes the three-slot exceptional square, allowing the remaining errors to use a two-slot class times a controlled singleton or a base divisor.

## Limits

Fibrewise zero is insufficient. At $a=1$ the extra curve can erase the entire strict gain. To iterate, refresh the vanishing test on each new support. In 053 disjoint color reserves pay for large drops before [repeated-color permutations](short-alternator.md) begin. Thereafter only color multiplicities are conserved. I did not independently check every refined pullback in §7 or the full combinatorial induction.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Removing an exceptional set of small probability does not give operational vanishing under arbitrary later reweighting. Test by taking the multiplier supported entirely on that set.
