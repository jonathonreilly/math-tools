---
name: Signed orbit count after a decision-tree prefix
does: Lower-bound full-depth inputs of each outcome using an alternating sum over remaining query orbits.
use_when: An increasing predicate becomes highly symmetric after a few adversarial answers.
kind: counting
field: Decision-tree complexity
status: proved
checked: Codex checked the integer trace sign, field change and two-outcome pairing by hand.
source: Hexagon 2612.05903v1 [Theorem 4.1 and §§5–6, pp. 9–15](https://hexagonmath.org/pdf/2612.05903v1#page=9)
found: 2026-12-22
---

## Statement

PROVED. Fix a correct deterministic query tree for an increasing Boolean function of $M$ bits, removing repeated queries. At a reached node fix present bits $A$, absent bits $B$ and nonempty remaining set $U$. Let a finite group $G$ permute $U$ preserving $g(S)=f(A\cup S)$, with normal $p$-subgroup $P$ (possibly trivial) and cyclic quotient. Write $\mathcal O=U/G$. At least
$$\left|\sum_{I\subseteq\mathcal O}(-1)^{|I|}g\left(\bigcup_{O\in I}O\right)\right|$$
extensions **of each answer** require all $M$ bits. Bounds at disjoint branches add.

## Why it works

The rejecting family $D$ is a simplicial complex. PROVED in §5. Splitting the tree at a query splits $D$ into a deletion and a cone on a link. The homology exact sequence bounds total augmented Betti number by the sum for the two children. Early constant leaves contribute zero. Full-depth leaves for a nonconstant last bit come in opposite-answer pairs (or prune redundant final queries first).

CHECKED. The sum of all orbit signs vanishes, so the displayed signed sum before absolute value is minus the face sign sum for fixed unions. On the subdivision of the $P$-fixed complex the cyclic generator fixes exactly the invariant flags, with orientation preserved. Alternating trace cancels boundaries and is bounded by total rational Betti number. Reduction modulo $p$ can only decrease boundary ranks. The Smith bound of §6 then controls this by the Betti number of $D$ over $\mathbb F_p$. Keeping the trace in characteristic zero preserves even multiples of $p$.

## Limits

Signs count orbits, including even-size orbits once. Different actions at the same node may count identical inputs. Neither arbitrary group actions nor nonmonotone predicates are covered. I did not check every arithmetic case for prescribed lengths.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. A Wilson integral lacks an increasing Boolean acceptance event.
- **Aanderaa–Karp–Rosenberg conjecture (2026-12-22)** Open in general. Search residual symmetries after each possible next query. A strategy fails if it assumes the tree must query a chosen edge or every available signed test vanishes on a necessary branch.
