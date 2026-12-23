---
name: Isolating a positive support by perturbing its complement
does: Give a capacity-independent chance of a unique optimum and a dual slack margin on unused arcs.
use_when: Tiny real primal values make support recovery by magnitude impossible.
kind: rigidity
field: Network optimization
status: proved
checked: Codex checked the injection, residual cycle slack and extension to bounded standard-form polytopes
source: https://hexagonmath.org/2612.05937v1 §§7.3 and 8.3, Lemmas 7.4–7.5 and 8.4, pp. 94 and 105–106
found: 2026-12-22
---

## Statement

PROVED for the paper's transshipment. CHECKED general isolation step. On a nonempty bounded polytope $\{x\in\mathbb R^m:x\ge0,\ Bx=b\}$, perturb any fixed cost vector by independent uniforms in $\{1,\ldots,R\}$, integer $R\ge2$. The minimum is unique with probability at least $(1-1/R)^m$.

For directed incidence $B$ (outgoing positive), integer original costs $c_0$, and $N$ at least the vertex and arc counts, take $c=2NRc_0+d$ with these perturbations $d$. Every c-optimum minimizes $c_0$. If unique, its support is an undirected forest and there are potentials with reduced costs $c-B^Ty$ zero on that forest and between $1/N$ and $(2N+1)\|c\|_\infty+2$ elsewhere.

## Why it works

CHECKED. For each perturbation in the smaller box ending at $R-1$, choose an optimal vertex. Its support columns are independent or one can perturb both ways. Raise every cost off that support by one. Competing points using the complement lose strictly, and the support equations have one solution. The unique new optimum therefore identifies which entries to decrement. Count this injection.

In the network, an improving difference decomposes into residual cycles. Some simple cycle improves original integer cost by at least one per unit and perturbations cost at most $NR$. For the unique perturbed optimum, every simple residual cycle using an unused arc costs at least one. Subtract $1/N$ on those arcs. No negative cycle appears. Negative shortest distances from a zero-cost super-source give the potentials, with equality on reversible positive arcs.

## Limits

The general injection need not preserve the old optimum. The latter assertion needs the cycle margin. These certificates do not give a fast search for the unknown support. I did not check the dynamic data structures or bit complexity.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. Isolating a single minimum can suppress entropy from near-minimizers, precisely the quantity a partition function retains.
