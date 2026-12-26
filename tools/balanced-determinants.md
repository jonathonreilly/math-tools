---
name: Simultaneous determinant balance for all powers
does: Reduce algebraicity of all rational Hodge tensors to selected products of determinant lines supplied by CM varieties.
use_when: A weight-one representation splits into classical standard blocks with a toric remainder and individually inaccessible volumes.
kind: algebraic
field: Hodge theory and invariant theory
status: proved
checked: CHECKED by Codex, dependent spanning lines, quantifier order and diagonal obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §§2.1–2.3, 3.5–3.6 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026/paper.pdf §1 theorem used for CM sources
found: 2026-12-26
---

## Statement

PROVED with the CITED companion CM theorem. Let $A$ be a complex abelian variety, $H=H^1(A,\mathbb Q)$, $k=\overline{\mathbb Q}\subset\mathbb C$, $R$ the derived group of the smallest rational algebraic group containing the Hodge circle. All spaces below are over $k$ unless specified.

- A rational summand with toric Hodge group splits into labeled CM embedding lines $\mathcal E_0$. Split its complement into blocks of nonzero summands. All projectors and all identifications must preserve the Hodge grading after **every** coefficient conjugation. A pair means a nondegenerate two-slot tensor of type $(1,1)$ under every such conjugation.
- Each symplectic or orthogonal block consists of copies of an actual representative $V_i$ with an alternating or symmetric self-pair respectively. Each linear block consists of copies of an actual $V_i$ of dimension at least two or its coefficient conjugate $\overline V_i$, with a pair between these two. The image of $R_k$ contains the simultaneous product of the corresponding $\mathrm{Sp},\mathrm{SO},\mathrm{SL}$ groups on these blocks, dual on opposite linear copies and trivial elsewhere.
- Write $D(W)=\bigwedge^{\dim W} W$ on distinct tensor slots and $\epsilon_\gamma(W)=h^{1,0}(\gamma W)-h^{0,1}(\gamma W)$. For **every** list $W_j$ of orthogonal representatives or either orientation of linear representatives, require the following implication. If **one** list $\ell_a$ from $\mathcal E_0$ gives
\[
 \sum_j\epsilon_\gamma(W_j)+\sum_a\epsilon_\gamma(\ell_a)=0
 \quad\text{for all }\gamma\in\mathrm{Gal}(k/\mathbb Q),
\]
then $\bigotimes_jD(W_j)$ alone is CM-supplied. Empty lists and repetitions are allowed. Supply in degree $d$ on $X$ means containment in the scalar extension of the sum of images of **whole** $H^{d-2j}(B,\mathbb Q)(-j)$ by rational cycles of codimension $\dim B+j$ on $B\times X$, with $B$ CM abelian or a point.

Then all rational $(p,p)$ tensors in $H^{\otimes 2p}$ are algebraic on the corresponding separate copies of $A$. This gives the rational Hodge conjecture for every power. Unconditional supply of all individual orthogonal and linear determinants also allows arbitrary CM factors to be added.

## Why it works

CITED. The classical tensor invariant theorems give spanning by pairings, determinants and CM lines, in every degree. PROVED. Each spanning line is pure after every conjugation. For each $\gamma$, group lines by the resulting bidegree. The groups of lines span a direct sum because their conjugates do. Project onto the balanced group. These projections fix the rational target and commute since every spanning line is a common eigenline, even when the list is dependent. Only finitely many subsets occur. Their product keeps exactly the simultaneously balanced lines. Pairs cost zero. Algebraic maps on $H^1$ and products give CM supply for what remains. Split a finite supplying surjection as polarizable Hodge structures. The rational lift is algebraic by the CM theorem. Alternating tensors and diagonal pullbacks give the powers.

PROVED example in §3.6. For three columns permuted cyclically by conjugation with imbalances $(-2,0,2)$ and no toric remainder, let $n_j$ count determinants minus their opposites. The conjugated equations give $n_3=n_1$, $n_1=n_2$ and $n_2=n_3$. Pair off opposites using the determinant of the pair tensor. What remains is a power of one full determinant or its dual, supplied by [weil-padding](weil-padding.md) for the split sixfold. For two columns $(0,-2)$ and a toric contribution fixed under their interchange, subtract the two equations to get the same equal-exponent conclusion.

## Limits

CHECKED. A test choosing new CM lines for each $\gamma$ can retain a line lying in no simultaneous solution. For example the columns $(1,1),(-1,1),(1,-1)$ allow either coordinate of the first to be cancelled separately by the last two, never both together. This is a linear constraint example. Surjectivity on each simple factor also misses a diagonal $\mathrm{SL}_2$, which fixes a mixed alternating tensor that the independent product moves. The manuscript's period classification and the companion CM proof have not been certified here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Gauge averaging at a vertex uses one diagonal group. Replacing it by independent groups on incident fundamental edges already loses the two-edge singlet. Failed as a shortcut to factorization.
- Rational Hodge conjecture (2026-12-26). ARGUED. At a special period, compute the integer kernel of the conjugate column imbalances, including toric columns. A primitive relation whose determinant product has no known algebraic supplier is the first outstanding case. Open beyond the stated classes.
