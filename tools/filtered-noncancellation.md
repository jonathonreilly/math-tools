---
name: Positive detection after filtered character transfer
does: Prove noncancellation of locally finite positive character sums even when their change of basis has mixed signs.
use_when: Tests must satisfy descent relations and positivity survives only at an extremal label.
kind: rigidity
field: Twisted endoscopy
status: proved
checked: CHECKED by Codex for the abstract order argument and the necessity of isolation
source: https://arxiv.org/pdf/2612.41383 · §2.5 Theorem 2.10, Lemmas 2.12 and 2.14, (2.8)–(2.11), §2.6 Theorem 2.17
found: 2026-12-26
---

## Statement

**PROVED** mechanism in the local vanishing theorem, **CHECKED** abstract version. A locally finite sum $\sum_i c_i F_i$ of linear functionals on a test space vanishes, $c_i\ge0$. Assume linear maps on the tests isolate disjoint packets of indices (on the contributing $F_i$ they act by the packet indicator), each packet containing only finitely many nonzero coefficients. Within a packet suppose $F_i=\sum_j a_{ij}G_j$ with finitely many target probes after grouping equivalent probes and discarding zero averages. Require the following.

1. The targets are leveled by nonnegative integers. For each level $d$ there is a test subspace where all higher targets vanish and level-$d$ targets restrict to linearly independent functionals.
2. Give source indices a totally ordered priority, allowing ties. For each $i$ there is a target $j(i)$ with $a_{i,j(i)}>0$ and $a_{k,j(i)}$ real nonnegative whenever the priority of $k$ is at most that of $i$.

Then every $c_i$ vanishes. There is no sign requirement on the other entries.

## Why it works

Isolate a packet. Induction upwards in level forces each grouped coefficient $\sum c_i a_{ij}$ to vanish. A maximal-priority positive contributor gives a strictly positive coefficient at its designated target, contradiction.

**PROVED** in the paper. Multipliers commute with constant terms and preserve compatibility of the tests. Cuspidal classes extend independently on each successive level. Prioritize largest norm of the induction parameter, then smallest Levi dimension after removing the auxiliary center. Unitriangularity forces any competing term in the chosen orbit to be leading, and equality of Levi dimensions reduces the pairing to the identity element of the finite group, giving positive dimension divided by group order. This allows the global trace identity (3.10) to force a lift.

## Limits

Packet isolation must act on the permitted tests. Without a maximal index the formal identity $\sum_{i\in\mathbb Z}(e_i^*-e_{i-1}^*)=0$ on finitely supported sequences defeats the priority argument. I did not rebuild the cited transfer theory or verify every auxiliary datum.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** A candidate test for whether registered field words see every low-energy sector. Require isolating operations within the observable algebra. One orthogonal sector on which every word has zero matrix element defeats it. Qualitative visibility alone gives no rate.
- **PROVED · Triality application (2026-12-26).** Also used to obtain finite character expansions in [the companion paper](https://arxiv.org/pdf/2612.41393), Lemma 17.1.
