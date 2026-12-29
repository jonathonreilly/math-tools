---
name: Sparse binary cuts by a forest of forbidden edges
does: Separates targets in a finite graph cover using cuts over very few mutually compatible base edges.
use_when: The cover kills exactly the nonconstant deck cohomology and forbidden base edges have no cycles.
kind: construction
field: Graph theory and topology
status: proved
checked: Codex checked the tree augmentation and added an explicit bound of q minus one selected edges.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §16.3 and §16.5, graph covers and central panel tests
found: 2026-12-28
---

## Statement

**PROVED.** Let $B$ be a finite connected graph with a nonempty finite family of connected cyclic $\ell$-covers $B_j$, $\ell>1$, and let $k$ be a finite field with characteristic prime to $\ell$. Write $A_j$ for deck averaging. Use the connected cover $Y$ of $B$ whose subgroup is exactly the intersection of the covering kernels further intersected with the kernels of all characters in $\ker(A_j:H^1(B_j;k)\to H^1(B_j;k))$, evaluated inside the respective covering kernels. Let $F$ be a forest of forbidden base edges. If $u,v\in Y$ have graph distance greater than $|F|$, some potential on $Y$ distinguishes them whose gradient is supported over just one base edge outside $F$.

**CHECKED refinement.** For $q\ge1$ target vertices, initially forbid at most $r$ edges. Suppose selecting one base edge forbids at most $a$ more, including itself, according to a symmetric incompatibility rule. If girth of $B$ exceeds $M=r+(q-1)a$, at most $q-1$ pairwise compatible allowed base edges suffice to partition targets into classes of diameter at most $M$ so that **every** binary assignment to classes extends to $Y$ with changes only over those edges. Each chosen base edge's distinct lifts must also be well separated if separation of individual changes is desired.

## Why it works

**PROVED.** On $B_j$ subtract the cochains of two oriented lifts of the same edge. Their difference has zero deck average and is a cocycle because the base is a graph. Its pullback integrates to a potential on $Y$. If all allowed differences give equal values at $u,v$, let $c_j$ be the chain projected from a path between them. Coefficients above every allowed edge are constant across lifts, so $(1-A_j)c_j$ lies over $F$.

Include isolated vertices in the forest. The boundary $(1-A_j)([v_j]-[u_j])$ must have augmentation zero on **each lift** of each tree. Distinct base trees would give a nonzero contribution on another lift from just one averaged endpoint. In the same base tree the two averages cancel, forcing both points into the same lift. Thus the unique base forest path $f$ joins the projected endpoints on every cover. A forest has no cycles, hence $(1-A_j)c_j=(1-A_j)f_j$ for its lift $f_j$. The comparison loop lifts to each $B_j$ and pairs trivially with all nonconstant deck classes there. Exactness of the defining intersection puts it in the subgroup of $Y$, so $f$ already joins $u,v$, contradiction.

**CHECKED.** Refine the tuple of potential values whenever one unresolved pair has distance above $M$. Each selection strictly increases the number of nonempty target classes, from one to at most $q$. Hence $q-1$ selections suffice in place of a bound by all pairs. Assign a bit to each tuple, extending arbitrarily to unused tuples. For a specified edge occurrence one can also force a change above its single base edge by using its own lift minus another lift.

## Limits

For a strictly deeper cover take two different points over the same point of the prescribed $Y$. Every one of the pulled-back potentials agrees on them, even with no forbidden edges. If the forbidden set has cycles, chains with the same boundary need not coincide.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), limited.** Sparse binary modifications resemble a center twist. Test the forbidden set for even a single plaquette circuit. The forest implication then needs a separate cycle argument, and support sparsity gives no free-energy bound.
- **PROVED · Boundary separation (2026-12-28), worked.** Avoid directions already occupied by other panels. The paper uses a finite angle list to bound incompatibilities and [exact local kernels](deck-annihilators.md) to recover the forest path upstairs.
