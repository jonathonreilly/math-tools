---
name: Reducing stable-set distances to splits of one stable set
does: Replace two arbitrary stable sets by disjoint parts of one stable set at least as far apart.
use_when: Adjacency means connected symmetric difference and a common compatible subset can be restored greedily.
kind: comparison
field: Polytope graphs and finite posets
status: proved
checked: Codex checked the nonexpanding map, its extension to graphs and the common-neighbor argument. The full band walk catalogue was not replayed.
source: https://doi.org/10.5281/zenodo.25643139 Lemma 2.4, p. 5 and Lemma 5.1 and Theorem 1.5, pp. 12–13
found: 2026-12-28
---

## Statement

**PROVED** for antichains. **CHECKED** graph version. For a finite simple graph take all independent sets as states and join two if their symmetric difference induces a nonempty connected graph. For any states $X,Y$ let $K=X\cap Y$, $B=Y\setminus K$, and $A=(X\setminus K)\setminus N(B)$ with $N$ the open neighborhood. Then $A,B$ partition an independent set and $d(X,Y)\le d(A,B)$. Thus the diameter is attained by such a split.

**PROVED.** In a finite poset use its comparability graph. If the graph of order ideals (edges between nested ideals with connected difference) has diameter at most two, then the antichain graph above has diameter at most four. **CITED** these are the order and chain polytope graphs.

## Why it works

**CHECKED.** For fixed independent $R$, set $\pi_R(S)=S\cup(R\setminus N(S))$. A connected difference with at least two vertices survives intact since each changed vertex has a neighbor on the opposite side. Each new difference vertex attaches to the old difference. A singleton change in $R$ disappears entirely, since no other member of $R$ sees it. All other singleton changes survive. Hence $\pi_R$ is nonexpanding. Apply it first with $R=(X\setminus K)\cap N(B)$ to the split, and then with $R=K$.

**PROVED / CHECKED.** For incomparable $p,q$ with a third element incomparable to both, compare $\downarrow p\cup\downarrow q$ and the complement of $\uparrow p\cup\uparrow q$. They are not nested. A common neighbor must lie below both or above both, impossible by disconnected differences unless $p,q$ have a common lower or upper bound. Now choose a maximal $t$ above some split element. At each end replace all elements below or equal to $t$ by $t$ in one move. If at most two other elements remain, toggle them. Otherwise each has a common lower bound with $t$ by the preceding observation and maximality. The set of all minimal elements below $t$ is an intermediate antichain adjacent to both modified ends, since $t$ connects all these minima.

## Limits

**CHECKED.** The completion need not preserve the size of a state or an exchange-only move rule. The second conclusion uses the order structure.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** For polymer supports a connected symmetric difference may require arbitrarily many physical updates. No measure or congestion estimate is retained.
- **ARGUED · Order versus chain polytope diameters (2026-12-28), open beyond diameter two.** Test the split reduction before bounding how much their diameters can differ in the reverse direction (source §7).
