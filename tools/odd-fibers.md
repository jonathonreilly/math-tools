---
name: Odd cross-intersections force even fibers
does: Cancel product coefficients in characteristic two without constructing a matching for each coefficient.
use_when: Local moves preserve a label and come from the intersection of two menus of allowable moves.
kind: algebraic
field: Combinatorial group theory
status: proved
checked: Codex verified the abstract parity proof and the projective-plane example. The group construction was not checked.
source: https://arxiv.org/html/2610.17090v1 §8.4.1 on family 196, parity argument
found: 2026-12-22
---

## Statement

**CITED** mechanism, **CHECKED** formulation. Let $U,V$ be finite sets. For each color $s$ let $\sigma_s,\tau_s$ be involutions defined on subsets of $U,V$ respectively. Suppose every pair $(u,v)$ admits an odd number of common colors, the simultaneous move is fixed-point-free on its domain for each color, and a map $P:U\times V\to W$ is invariant under every simultaneous move. Then every fiber of $P$ has even cardinality.

For $P(u,v)=g_u h_v$ in a group this implies
$(\sum_{u} g_u)(\sum_{v} h_v)=0$ in the group algebra over a field of characteristic two. Either factor is nonzero if at least one of its labels has odd multiplicity.

## Why it works

Form one undirected edge per color orbit inside each fiber, keeping parallel edges. Every degree is odd, so the sum of degrees is congruent to the fiber size modulo two. It is twice the number of edges. For menus, use lines of a projective plane of even order $q$. Distinct lines meet once and equal lines meet in $q+1$ points. The parity test holds without imposing a particular edge pairing. Realizing the involutions is a separate task.

## Limits

A loop from a fixed pair invalidates the count. Odd intersections do not protect the factors from cancellation or imply torsion-freeness. For odd characteristic the degree sum need not vanish modulo the characteristic.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** Mod-two cancellation of multiplicities does not cancel positive real weights. A center sign still requires equal opposite weighted contributions.
