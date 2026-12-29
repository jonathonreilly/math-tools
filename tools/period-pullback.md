---
name: Counting whole periods through inverse maps
does: Preserves an overlap in units of the changing translation period with only additive loss per step.
use_when: A periodic competitor appears at an unknown depth and its primitive length can grow on pullback.
kind: rigidity
field: Geometric group theory
status: proved
checked: Codex checked projection equivariance, the uniform depth estimate and the period change between subgroups.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Baumslag-Solitar-free-one-relator-groups-are-hyperbolic-September-25-2026/paper.pdf §6.3–6.5, failure axis and pullback of whole periods and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §8.2, cyclic indices and phase uniqueness
found: 2026-12-28
---

## Statement

**PROVED.** In the unit Cayley tree of a finite-rank free group, let $\psi$ be an automorphism and $B$ an integer bounding the distance of each image vertex on any line from its tightened image line (the geodesic between its mapped ends). Such a bound exists by the CITED quasigeodesic lemma. If one line is the axis of $z\ne1$ and another shares $[u,z^k u]$ with it, then for $k>C=4B+2$ their tightened images share at least $k-C$ whole periods of $\psi(z)$. Non-powers stay non-powers.

Suppose at step $n$ two lines have at least $A2^n-E$ periods of the second in common, and pulling back $n$ steps, each with loss at most $C$, makes the first periodic with period $d$. If $A>\max(C,E+d+1)$ for $E\ge0$, the two lines coincide. Here all lines and maps are in actual tree coordinates and directions can be aligned.

## Why it works

**CHECKED.** Project $\psi(u)$ to the new axis at $a$. The other endpoint projects to $\psi(z)^k a$ exactly. Both projections lie within $2B$ of the other line. Trimming $2B+1$ translates at each end puts the entire middle on both lines by the tree property, since a translation has length at least one. No rounding per letter is involved. The estimate $2^n\ge n+1$ gives $A2^n-E-nC>d+1$. If the new second period is $b$, this gives at least $d+b$ shared letters. On the first $d$ positions the first pattern is invariant under addition of $b$ modulo $d$ by agreement. Both patterns thus repeat the same $\gcd(d,b)$ block. A shared vertex and labels determine the line.

**PROVED application.** Transport a positive-mass cylinder along an expanding return on a subgroup whose line set has measure zero. Endless successful returns would put that mass, after recentering, in arbitrarily small neighborhoods of the null set in a fixed compact window. At the first failure, read two different path stabilizers simultaneously. A component of their finite graph product has rank at most one by the intersection hypothesis. In a graph of at most $D$ edges its long reduced reading has a periodic middle after deleting at most $D$ edges per end. To move the actual axis into a subgroup with $V$ core states, use $(V+1)D$ shared letters in its hull. Two of $V+1$ same-phase vertices repeat a state, so a power of index at most $V$ of that very translation lies in the subgroup. Only then pull periods back there.

**PROVED companion refinement.** For a sequence of window transfers where primitive roots can change index, assume the consecutive period counts satisfy $p_{j-1}\ge r_jp_j-C_0$ whenever enough whole periods remain to pass a fixed threshold. If every contiguous product of the positive ratios lies between $1/H$ and $H$ with $H\ge1$, unrolling gives $p_{t-s}\ge p_t/H-C_0Hs$ for $s\le t$. A terminal count $\ge c100^t-C_1$ with $c>0$ makes this self-sustaining for all sufficiently large $t$. A fixed initial arc then cannot contain the recovered periods. In §8.2 each comparison uses the common power of two actual roots. Its two indices are bounded by $B$ using finitely many core edge orbits and trivial oriented edge stabilizers. A nonunit index creates a pair of distinct continuations with a cyclic intersection. A repeated marked pair at a new height would commensurate the same height-zero cyclic group with a nonzero-height transporter. Excluding this and using finite marked types bounds the number of nonunit indices by $E$, so take $H=B^E$.

## Limits

The first assertion is independent of carrier geometry. The failure argument additionally needs finite window types, uniform growth and zero carrier mass. A rank-two product may support arbitrarily long nonperiodic readings. Translation roots in an ambient group and a subgroup can differ.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Block integration is generally many-to-one. A loop and the same loop with an unresolved fine plaquette can have identical coarse words and different holonomy. This prevents the inverse step.
- **PROVED · Gersten’s conjecture (2026-12-28), worked.** A bounded-period competitor pulled back to a late periodic trajectory must be its actual axis, contradicting uniqueness of the next transfer.
