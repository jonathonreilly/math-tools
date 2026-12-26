---
name: Quadratic algebra from rank-two cuts
does: Replace all rank-two matrix flattenings of a tensor by one commutative two-dimensional product model over its original field.
use_when: Every bipartition has small rank but ordinary tensor rank may exceed two.
kind: algebraic
field: Multilinear algebra
status: proved
checked: Codex checked the pivot shortening, common plane and cyclic module formulas over arbitrary fields.
source: https://hexagonmath.org/2612.08196v2 §§2–4, product representation, transfer and cyclic lemmas
found: 2026-12-26
---

## Statement

PROVED. For any field $F$, $d\ge2$ finite axes of sizes $n_i\ge2$, a tensor $T$ has matrix rank at most two on every bipartition iff there exist $a,b\in F$ and tables $f_i:\{0,\ldots,n_i-1\}\to A=F[\omega]/(\omega^2-b\omega-a)$ with
$$T(x)=[\omega]\prod_i f_i(x_i),$$
where $[\omega]$ extracts the coefficient of $\omega$ in the basis $1,\omega$. Splitting the product at a cut proves sufficiency.

## Why it works

CHECKED. If every singleton cut has rank at most one, cross-multiply about a nonzero entry to get a product (the zero tensor is immediate). Otherwise take two independent rows on axis $i$, and write their two-entry columns as $u(x)$. Shorten the distance between independent columns $X,Y$. At a differing coordinate swap its values to make $U,V$. If $U,Y$ or $X,V$ are independent the distance drops. If $X,U$ are independent there is a pivot differing on only one axis. Otherwise $U=0$ and $V$ is proportional to $X$, so adding one slice to the other gives independent $X+U,V+Y$ agreeing at that coordinate. This is reversible, also in characteristic two.

PROVED. With a pivot on $i,j$, put the two pivot columns into an invertible $P$. Vary the remaining coordinates $w$, and right multiply the resulting two-column block by $P^{-1}$. The cut against $\{i,j\}$ puts all matrices in a plane through $I$, hence in $\langle I,H\rangle$ for nonscalar $H$ (choose any if all scalar). On cut $\{i,k\}$ the reference rows are a basis, so each one-coordinate change from the reference acts by its matrix for all settings of the others.

CHECKED. Pick a row $p$ with $p,pH$ independent. Set $a=-\det H,b=\operatorname{tr}H$. The map $v\mapsto (pHv-bpv)+(pv)\omega$ intertwines $H$ and multiplication by $\omega$ by Cayley–Hamilton. Every row is coefficient extraction after one multiplication. This represents both pivot axes and all intervening changes. Undo slice additions on the tables.

## Limits

ARGUED. The rank hypothesis is exact. A nonsplit quadratic need not give two rank-one summands over the ground field. I did not rederive the finite-field multiplication spectrum or replay the reported Lean formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — diagnostic only. Test a proposed two-channel boundary tensor on a crossing cut. A rank-three minor excludes this representation. If it passes all cuts, check what noncommuting data were lost in the common commutative algebra.
