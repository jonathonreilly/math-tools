---
name: Saturating partial assignments in derivative matrices
does: A squarefree polynomial converts tape connectivity to a single middle-order rank correction.
use_when: Unintended partial configurations swamp the rank signal of a sparse encoding.
kind: construction
field: Algebraic complexity
status: proved
checked: Incidence signing and the three path gains by Codex (hand check)
source: https://hexagonmath.org/2612.05789v1 §§2–3, Lemma 3.1 and (7), pp. 11–16
found: 2026-12-22
---

## Statement

PROVED, block version. A two-phase one-bit machine has $m\ge1$ binary cells and rules $(u,i,b)\to(v,i,c)$ changing phase. Use one state variable $Z_u$, literals $\ell_{ib}$, $R_i=\prod_{j\ne i}\ell_{j0}\ell_{j1}$. For each rule include
$W_\rho y_\rho R_i(Z_u\ell_{ib}+Z_v\ell_{ic})$.
For each state and cell include $Z_uW_{ui}p_{ui}q_{ui}R_i$. All extra variables are private. Add
$x_S[W_A(Z_s+Z_*)+W_B(Z_*+Z_t)]$
with fresh labels, distinct phase-zero endpoints, opposite phase for $*$, and $x_S$ the product of the zero literals on $m-a$ cells, both literals on $a$ reserve cells and $m-a$ fresh helpers.

For integers $0\le a\le m$ and $0\le k\le2m$, use rows of size $k+1$ with one state and no $W$, columns of size $2m+1-k$ with one $W$ and no state, entry one for disjoint parts of a term and zero otherwise. Before adding the closing terms, form a graph on rows consisting of a state and literals meeting every cell. Join two rows when they share a column. Assume reserve bits are preserved. For each reserve pattern (one or both literals in each reserve cell), take the two endpoint rows with that pattern and only the zero literal at every nonreserve cell. Assume these rows are connected iff **no** reserve cell doubles and a common bit $\chi=1$. The rank gain from the closing terms over any field is
$$2\binom{2m}k-\binom{m+a}k+[X^k]X^{m-a}(2X+X^2)^a-{\bf1}_{k=m}2^a\chi.$$

## Why it works

CHECKED. Sign one phase to orient doubletons. Rows missing a cell have private unit pivots, so a path on such rows gains just its middle vertex. Helper paths gain two. Remaining paths gain two less one for connected ends, independently since doubled positions and reserve values are invariant. In the paper the initial inspection disables runs on doubled reserves. Transposition doubles the signal at the middle order.

## Limits

The graph on fully covered literal rows uses rules only on singly occupied read cells. Check connectivity there, including malformed runs. I did not verify the full machine compiler or logspace offset arithmetic.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A Boolean rank correction gives no control of weighted positive spectra.
- Algebraic complexity (2026-12-22) — PROVED application. The paper encodes polynomial-space decisions even with totally unimodular derivative matrices.
