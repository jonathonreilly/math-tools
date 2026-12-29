---
name: Signed exit shifts on zero-cost sink components
does: Produces a rate-independent mixture of optimal rooted trees certifying every circulation for one binary cut.
use_when: Costs can be translated by tail and every cut coefficient has only two potential levels.
kind: construction
field: Combinatorial optimization
status: proved
checked: CHECKED by Codex by deriving the exit sign from balance, constructing a simultaneous minimum-exit optimum and checking minimax order.
source: https://doi.org/10.5281/zenodo.25652187 §7.1 Theorem 7.3, §9 Lemmas 9.2–9.3 and Theorem 9.4, pp. 27–28, §12.2
found: 2026-12-26
---

## Statement

**PROVED.** On a finite strongly connected loopless digraph with at least two vertices fix real arc costs $d$ and $v=1_S$ for a vertex subset $S$. A family $\alpha$ consists of one spanning in-tree to each root, each uniquely optimal for the same additive arc score. Write $G^\alpha_a$ for the sum of $d$ in the tree rooted at $a$. There is a distribution $\theta$ on such families and a potential $\psi$ with
$$\psi_a-\psi_b\le(v_a-v_b)\left(\sum_\alpha\theta_\alpha G^\alpha_a+d_{ab}\right)$$
on every arc. Neither depends on a choice of circulation.

## Why it works

**CHECKED.** First fix one nonnegative circulation $q$ and seek a family making the sum of the right side against $q$ nonnegative. Subtract each outgoing row's minimum in $S$ and maximum outside. This translates each tree-plus-edge cost by the same constant, which cancels. Costs are now nonnegative inside and nonpositive outside, classified by tail.

Induct on the number of nonzero costs. Construct nonpositive scores zero on zero-cost arcs such that every maximizing family works. If the zero graph is strongly connected, score all other arcs $-1$. Otherwise take a proper sink component $C$ of that graph. Subtract $t$ from every exit cost, choosing the nearest positive or nearest negative exit cost to zero so $t\Delta\ge0$, where
$$\Delta=\sum_{a,b\in C}q_{ab}(v_b-v_a)=\sum_{\rm out}q_{ab}v_a-\sum_{\rm in}q_{ab}v_b.$$
Balance proves the identity. If exits have one sign, equal incoming and outgoing mass and $0\le v\le1$ guarantee feasibility. Old zeros persist and at least one exit becomes zero.

From the inductive score subtract one per exit. An old maximizing tree can attain the minimum exit count $1_{r\notin C}$. Reroute inside along zero arcs to the root or to the tail of the last exit on a path to the external root, retaining that exit. Scores cannot decrease. Thus new maximizers are old maximizers with minimal exits. Restoring $d$ adds $t\Delta$ to the summed inequality by telescoping. A small generic perturbation breaks ties at all roots.

**CITED** finite minimax on unit-mass circulations now gives a common mixture. Every cycle has nonnegative cost, so shortest distances to a fixed vertex give $\psi$.

## Limits

**ARGUED.** Different cuts can require different mixtures. Summing the result over levels does not solve the general potential case. Section 12.2 reports an external three-level obstruction to this shift strategy. I did not reproduce that search.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. An interface indicator could be binary, but the stationarity reduction to these particular tree costs is missing. The proof works with abelian data too.
- Fancher–Horowitz conjecture C (2026-12-26) · ARGUED. For three levels first test the example in §12.2 before trying to preserve several cut inequalities with one family.
