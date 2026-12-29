---
name: An extra generator forced by a quadratic refinement
does: Improves a spanning lower bound for transvection generators by one without identifying the full image group.
use_when: An action in characteristic two contains transvections on a basis and on a sum of orthogonal directions.
kind: rigidity
field: Mapping class groups
status: proved
checked: Codex checked the polarization formula and the spanning and basis cases directly.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehn-lickorish-twist-generation.html §5, DR 2.1
found: 2026-12-28
---

## Statement

**PROVED** argument in DR 2.1. Let $V$ have finite dimension $d$ over $\mathbb F_2$ with nondegenerate alternating form $B$. Let $T_v x=x+B(x,v)v$. Suppose $G\leq Sp(V)$ contains $T_v$ for a spanning family of nonzero directions, including $u,w,u+w$ all nonzero with $B(u,w)=0$. Then any generating family of $G$ consisting of such transvections has size at least $d+1$. It suffices to apply this to a quotient action.

## Why it works

**CHECKED** if at most $d$ generators suffice, their directions span, since otherwise a common nonzero orthogonal vector is fixed, impossible for the given family. They form a basis $v_i$. Set
$$q(\sum a_i v_i)=\sum_i a_i+\sum_{i<j}a_i a_j B(v_i,v_j).$$
Expanding gives polarization $B$, hence $q(T_v x)+q(x)=B(x,v)(q(v)+1)$. All generating directions have value one, so the whole group preserves $q$. Nondegeneracy forces value one at each nonzero transvection direction in $G$. But $q(u+w)=1+1=0$.

## Limits

If $B(u,w)=1$ the contradiction disappears. The paper gets $d=2g$ and the orthogonal sum from the crossing pattern for genus $g\ge2$. **CITED** I did not recheck the realization of the curves or their transvection action. The bound counts individual twists. A single product can move several directions.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no direct use.** A lower bound on the number of moves on binary fluxes gives no estimate for their mixing rate.
