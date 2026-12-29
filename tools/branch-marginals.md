---
name: Coupling all root marginals for one source by cycle contraction
does: Represents an entire outgoing block of a tree marginal matrix by one distribution on simultaneously optimal families.
use_when: All roots must share a coupling but only the outgoing edges of one vertex are observed.
kind: construction
field: Probability on graphs
status: proved
checked: CHECKED by Codex by path prescription, edge switching and a separate Lean 4.36.0 enumeration of the five-state obstruction in Family.lean.
source: https://doi.org/10.5281/zenodo.25652187 §11.2 Theorem 11.3 and Corollary 11.4, p. 32, §2.3 equation (6)
found: 2026-12-26
---

## Statement

**PROVED, source sketch.** On a finite strongly connected loopless digraph with positive rates $W$ and fixed vertex $x$, let $P_{r,e}$ be the product-weighted inclusion probability for in-trees directed to $r$. There is a distribution on families $(T_r)_r$ of such trees with
$$\Pr(e\in T_r)=P_{r,e}\qquad\text{for every }r,\ e=x\to b.$$
In each family one common arc score makes $T_r$ the unique maximum total-score tree for every $r$. Hence the aggregate arc counts determine that family.

## Why it works

**CHECKED, details of the construction.** Let $q_{ab}=A_aW_{ab}$ with $A_a$ the total in-tree weight at $a$. Sample an out-tree from $x$ with weights $\prod q_{ab}$. Prescribe its paths from $x$ to all roots simultaneously. To do this, join the tree path from $x$ to a predecessor of $x$ to its return edge. Contract the resulting cycle, retaining parallel edges and deleting loops. The remaining out-tree is rooted at the contracted vertex. Recurse, ending at one vertex. On lifting, first maximize the count of cycle edges, then the contracted score. Every optimum uses all cycle edges except one. For an internal root break at that root, otherwise break at the tail of the selected exit. These lifts exist and are unique given the contracted tree. Travel from $x$ to the break follows the prescribed path. Finite lexicographic scores are realized by real weights.

To check the average, reverse the sampled out-tree toward $x$. For a fixed $e=x\to b$, colour a vertex by whether the last step to $x$ is the reverse of $e$, with $x$ itself coloured zero. Write $h_i$ for its mean. At $i\ne x$ mark a candidate outgoing reverse edge $i\to j$ of weight $q_{ji}$. If $j$ descends from $i$, both colours agree. Otherwise switch the tree edge at $i$ with the mark. This involution preserves product times marked weight and reverses the colour difference. For a step straight to $x$ use its edge indicator as destination colour. Thus
$$\sum_{j\to i} q_{ji}(h_i-h_j)=q_e\,1_{i=b},\qquad h_x=0.$$
Flux balance and the adjoint identity $L(q)^\top P_{\cdot,e}=q_e(\mathbf e_b-\mathbf e_x)$ give the same equations. The maximum principle gives uniqueness.

## Limits

**PROVED in §2.3, CHECKED independently.** One mixture for every source fails even if all families determined by their aggregate counts are allowed. On vertices $0,\ldots,4$ use arcs $01,02,12,13,24,30,34,41$ with rates $2,1,2,1,1,1,2,1$. Let $x_r,y_r,z_r$ record use of $02,13,34$ at root $r$, respectively. Every family unique at its aggregate counts satisfies
$$z_1+y_0+x_4-x_1-y_2-z_2\le1.$$
The true marginal value is $1/3+6/19+9/25=1438/1425$. For instance, root 2 admits masks $x+2y+4z=0,1,3,4,5$ of weights proportional to $4,2,1,8,4$. Since $y_0=1$, it contributes $1-(1+8+4)/19$ together with the two subtractions at root 2. This separation acts on the whole matrix and does not refute a statement for one fixed vector of costs.

**CHECKED.** In the separate Lean check, discard a mask if a root bit is used or some vertex fails to reach the root in four steps. Counts of the three marked arcs determine all counts, since each tail fires four times over all roots. Encode these in base five. Sum $512^{\rm code}$ over all 280 families, then over just the violators. No count can carry. Of 50 occupied codes, 12 occur once, and none of these occurs among violators. Multiplying the three row weights also at missing tails only introduces a root-dependent factor. The kernel checked these finite identities, with no axioms. The translation from trees to masks is by hand.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Even a common first-step coupling would leave the rest of the cut unconstrained. A Wilson return sees many links simultaneously.
- Fancher–Horowitz conjecture C (2026-12-26) · ARGUED. Test compatibility for two nonconstant tails. A failure of simultaneous marginal matching would still leave the weaker scalar comparison open.
