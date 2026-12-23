---
name: Forest connection odds on the terminal union
does: Express unrooted forest odds exactly as a conditional conductance or a first-hit attachment product.
use_when: The numerator and denominator have different terminal partitions but an identical exterior sum.
kind: comparison
field: Random forests and electrical networks
status: proved
checked: CHECKED by Codex — checked both decompositions, the equality case and a set-valued counterexample.
source: https://hexagonmath.org/2612.05727v1 — §3, proof of the connection bound, and §6, Connections to sets
found: 2026-12-22
---

## Statement

PROVED. On a finite multigraph with nonnegative weights $y_e$ give each spanning acyclic edge set weight $\prod_{e\in F}y_e$, isolated vertices allowed. For $u\ne v$ let $S$ be the union of their two component vertex sets. Then
$$\frac{P(u\leftrightarrow v)}{P(u\not\leftrightarrow v)}
=E[C_{\rm eff}^{G[S]}(u,v)\mid u\not\leftrightarrow v]\le C_{\rm eff}^G(u,v).$$
Conductances are $y_e$. Equality holds exactly when deleting all direct edges leaves no positive path. For a target set $T$ excluding $u$, the corresponding odds equal
$$E[\prod_{U:U\cap T\ne\varnothing}(1+y(U\cap T,S_u))-1\mid u\not\leftrightarrow T],$$
over forest components $U$, where $y(A,B)$ sums edge weights between the sets and $S_u$ is the component of $u$.

## Why it works

At fixed union the common exterior factor is the forest sum of the induced complement. Inside, Kirchhoff (CITED) relates tree and separating two-tree sums by conductance, including zero by continuity. Rayleigh gives the bound. CHECKED. The empty forest tests equality since its induced conductance is just the direct sum. For the product formula root at $u$ and detach every first target on a descending branch. Reverse by attaching a nonempty selection of target components, each by one edge ending in its target subset.

## Limits

Two disjoint unit edges between two terminal sets give odds $3$ and shorted conductance $2$. The paper's exponential lower bound on disconnection via the boundary product is conjectural and only tested. I did not replay its enumeration.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct Wilson forest representation seen. Natural target is polynomial connection decay for the planar arboreal gas, for which the paper gives a conditional annulus argument.
