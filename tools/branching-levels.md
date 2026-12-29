---
name: Recreating branching sets at sparse levels
does: Prove uniqueness of an infinite cluster with one missing translation direction.
use_when: A boundary count ties at one height but insertion remains possible on arbitrarily distant layers.
kind: local-to-global
field: Dependent percolation
status: proved
checked: CHECKED by Codex on the order of limits and the lower-tail subtraction
source: https://hexagonmath.org/2612.07443v1 §§1–2, assumptions A1–A3 and steps 1–4
found: 2026-12-28
---

## Statement

PROVED. On nearest-neighbor $\mathbb Z^k\times I$, $k\ge1$, $I=\mathbb N_0$ or $\mathbb Z$, take horizontally stationary bonds or finitely many vertex colors with one specified color. For every finite vertex set $F$ let $p_F$ be the probability, given the exterior, of opening all internal edges or setting every vertex of $F$ to the specified color. Assume $p_F>0$ a.s. For some height set $\mathcal H$ unbounded in each infinite direction assume for every fixed $n$,
\[
 \lim_{\delta\downarrow0}\sup_{h\in\mathcal H}P(p_{\{0,\ldots,n-1\}^k\times\{h\}}<\delta)=0 .
\]
There is almost surely at most one infinite cluster of the chosen kind.

## Why it works

A horizontally invariant count event is measurable off any finite set up to null sets by translating cylinder approximants. Insert a connecting box to exclude any finite count greater than one. If three clusters can meet a box, insertion creates a branching box. Pack translates along the base, then delete the entire base array $W$. Contracting the branching sets and counting leaves gives at least $c|D|$ expected distinct infinite components adjacent to $W$ for horizontal footprint $D$.

Fix any $J$ good levels, paired above and below on the full lattice. At each level only $o(|D|)$ components can exit the sides first. Pack cubes of side $n$ with $4n^{-k}\le c/2$. Subtract two hits per cube and divide by $n^k$ to count cubes meeting three components. The event that opening the cube creates branching in the graph minus $W$ depends only on its exterior. Choose $\delta$ with bad probability at most $c/8$. Each cube contributes at least $\delta(P(\text{three hits})-c/8)$. The leaf bound again gives $J\delta n^{-k}c/4\le2$ as the footprint grows, impossible for arbitrary $J$.

## Limits

CHECKED that the two-level packing uses at most $2n^{-k}|D|$ cubes and loses at most $cn^{-k}|D|/4$ in the subtraction. $J$ must stay fixed during the footprint limit. No independence or deletion tolerance is needed. I did not check the long-edge extensions.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Even uniqueness for a positive geometric representation would leave the correlation length uncontrolled. Test the layer insertion bound uniformly in the cutoff before applying it to any such representation.
