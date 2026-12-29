---
name: Encoding directed tree transitions with a commutative gate
does: Transfer existence and lower bounds for accepted ordered trees to synchronization using one symmetric binary operation and a swap.
use_when: Leaves must start at full support and arbitrary unintended target terms must also obey the lower bound.
kind: construction
field: Automata theory
status: proved
checked: CHECKED by Codex. Checked the largest bad slot reset, first singleton, and both initialization branches.
source: https://hexagonmath.org/2612.09650v1 §2, table, decoding lemma and three-tag compiler theorem.
found: 2026-12-28
---

## Statement

PROVED. Partition finite $B$ into at least two nonempty ordered slots, each with distinct seed $c_i$ and poison $P_i$. Let $C$ be all seeds, $G$ any subset excluding all poisons. A cover meets every slot. A partial ordered binary table $\nu$ acts on subsets by all defined pair outputs. Assume the image of any two covers covers and contains every poison in their union. Source leaves have value $C$, nodes apply $\nu$ and acceptance means value contained in $G$. Use expanded trees with independent leaf occurrences, height zero at leaves.

On $3|B|+2$ states $p,q,D_x,L_x,R_x$ use the swap of $p,q$ and the following unordered binary table, default output $p$.

- $p,D_x$ gives $L_x$ and $q,D_x$ gives $R_x$.
- $L_x,R_y$ gives $D_{\nu(x,y)}$ when defined. Two $R$ inputs in slot $i$ give $D_{P_i}$.
- Two $L$ inputs give $p$ if both good. With just one good use $D_{c_i}$ for **its** slot. With neither good use the smaller slot's seed in tag $D$.

There exists a target term with singleton support starting from full-carrier leaves if and only if some source tree is accepted. If the separate source minima are $h,m$, every synchronizing term has height at least $h+1$ and at least $2m$ leaves.

## Why it works

CHECKED. For two covering $L$ fibers, take a bad element of highest bad slot across both fibers. Pair it with each slot of the other. Earlier slots win even if bad and later slots are good. Thus any failure emits all seeds. Every nonempty fiber therefore covers. A clean fiber (no poisons) decodes to a contained source value by induction. It contains a reset seed set, a copied clean fiber or an ordered image of two clean fibers by poison persistence. Each binary node produces anchor $p$ alone among anchors. At a first singleton both children have data, neither can contain $D$ since the opposite anchor copies it, and neither can contain $R$ because any opposite outer tag yields data. Both $L$ fibers must be good. Decode both, adding their costs.

For construction write a square for two independent copies combined, and a swapped square for swapping each copy first. With $U=C\cup\{P_i\}_i\cup\nu(B,B)$ three successive squares of the full set give, suppressing anchor $p$, $D(U)L(B)R(B)$, $D(U)L(U)$, $D(C)L(U)$. One more square or swapped square gives $D(C)L(C)$ or $D(C)R(C)$. If $C$ is good, two ordinary squares from the left form finish. Otherwise combining left and right representations of $S,T$ gives $D(\nu(S,T))L(C)$, whose two square choices re-encode the result. Twice squaring a left good representation gives pure $D(C)$. Replay the accepted tree with pure tags and square twice to finish.

## Limits

CHECKED. Reusing one input variable would couple the two supports and break the Cartesian-product rule. The cost bound is for expanded leaves. I did not check the exact padding or the full complexity reduction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. A finite binary support invariant charges no mass to an allowed path.
- Černý-type reset bounds (2026-12-28) — ARGUED, untested as a comparison for tree automata. The two-child gate prevents a direct inference about ordinary word automata.
