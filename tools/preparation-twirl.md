---
name: Trace contraction by a trimmed preparation law
does: Convert a small mean normalized trace in a random environment into an iterated matrix bound.
use_when: A preliminary randomization can dominate uniform orientations jointly with the environment used next.
kind: decay-and-gaps
field: Random walks and representation theory
status: proved
checked: Verified the ordering of conditioning, positivity, clipping loss and iteration (Codex, by hand)
source: OpenAI 238 [§4, preparation truncation and contraction over chunks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-permutations-in-a-revealed-switching-environment-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in the free-slot setting. CHECKED in the following finite form. Let $\rho$ be a unitary irreducible of a finite group $G$, of degree $D$. Conditional on any incoming history, draw a record $e$, observe $z=z(e)$, and form $B_e=\sum_g w_e(g)\rho(g)$ with nonnegative weights of sum at most one. Require

$$
 E[1_{\{z(e)=z\}}w_e(g)]\le \pi(z)/|G|
$$

for a probability $\pi$ on a finite set. For the next random matrix $F$ assume $E[F^*F\mid e]=A(z)$ including the incoming history in the conditioning. Set $b=\sum_z\pi(z)\operatorname{tr} A(z)/D$. Then

$$
 E[(FB_e)^*(FB_e)]\preceq b I .
$$

The product of $J$ such stages, latest on the left, has expected squared matrix bounded by $b^J I$ if the bound holds conditionally with a common upper bound $b$ and past products are measurable at each restart.

To obtain the premise from an untrimmed joint law $p(z,g)$, multiply the conditional weights by $\min(1,\pi(z)/(|G|p(z,g)))$, using one on null atoms. Expected lost mass is exactly $d_{\rm TV}(p,\pi\otimes U_G)$.

## Why it works

CHECKED. Apply Cauchy–Schwarz to $A(z)^{1/2}B_ev$ before averaging. This leaves positive terms $w_e(g)\rho(g)^*A(z)\rho(g)$, so domination applies entry by entry in the sum over $(z,g)$ in positive-operator order. Uniform conjugation has scalar value fixed by its trace. Condition on the past to iterate. The clipping formula is the sum of the positive excesses.

PROVED in the application. In one sweep shared endpoints in two copies force coincident paths. If at most $L$ carriers visit fewer than $d/4$ free pairs, agreement on $a>L$ named endpoints forces at least $d(a-L)/8$ fair bits in copy two, since a pair is visited at most twice by those carriers. The paper then uses a CITED character estimate on permutations with few fixed points.

## Limits

CHECKED. If the orientation depends on $g$, take $A_g=\rho(g)P\rho(g)^*$ for a rank-one projection and $B_g=\rho(g)$. The product has squared matrix $P$ even though the normalized trace is $1/D$. Trimming must be charged again for each stage. I did not verify the cited character theorem or the full mixing constants.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Split a slab into preparation and active parts and test whether a relative boundary orientation can be made Haar conditional on gauge-invariant data at small total cost. Kill the proposal if the only rotations available are gauge changes on singlets, or the active matrix remembers the rotation as in the rank-one example. A useful result would need a nontrivial action on physical multiplicities and a summable trace estimate.
