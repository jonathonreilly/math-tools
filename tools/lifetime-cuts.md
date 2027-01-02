---
name: A directed cut formula for truncated persistence
does: Convert the sum of capped finite lifetimes on a path into a binary optimization that supports sorting and sampling.
use_when: Merger times are hard to compare individually but the increments can be coupled or interleaved.
kind: comparison
field: Persistent homology and graded roots
status: proved
checked: Codex checked the clipped recurrence and level count, the sampling cost, and equality on one valley pair.
source: [Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/seifert-degree-bounds.pdf) · §2.2 Lemmas 2.1–2.2 and §3 Propositions 3.1–3.2 pp. 4–5
found: 2026-12-29
---

## Statement

PROVED. Take a finite path of integer vertex heights $u_0,\ldots,u_n$, $n\ge1$, edge increments $d_i=u_{i+1}-u_i$. Add edges in the sublevel filtration when both ends are present. At a merger keep an oldest component and assign the dying one lifetime $\ell$ equal to death height minus birth height. For positive integer $c$, writing $d^\pm=\max(\pm d,0)$,
$$\sum_{\rm finite}\min(c,\ell)=E_c(d)=
\min_{x\in\{0,1\}^n}\left[\sum_i(x_i d_i^++(1-x_i)d_i^-)+c\sum_{i=0}^{n-2}(1-x_i)x_{i+1}\right].$$
For $kN$ increments, $k,N\ge1$, the sum of $E_c$ on the $k$ residue subsequences is at most $E_{kc}$ on the original. For any finite rectangular array of rows, sorting the entries of each column increasingly cannot increase total $E_c$.

## Why it works

CHECKED. Prepend a fall from the maximum $M$ if needed, freely labelled one. Relative to paying all drops, runs of ones gain net drops minus entry fees except on the first edge. Let $A,B$ be best closed gain and best open gain including the pending starting height. Start at $(0,M)$. At a new height $u$ use the old values to update $(\max(A,B-u),\max(B,A+u-c))$. Thus $v=B-A$ is clipped to $[u-c,u]$, and the increase of $A$ is the downward change of $v$. For each integer $h<M$ the downward crossings of $u$ count components at $h$. Those of $v$ count components at $h+c$ already hit at $h$, since the state resets above $h+c$. The difference counts deaths in $(h,h+c]$ of components born by $h$. Summing gives the formula.

Restrict the optimal labels to residue subsequences. Every new rise crosses an old one, charged at most $k$ times. For sorting, keep each column's number of ones and put them first. This minimizes the site cost because switching to one adds $d_i$, and minimizes rises simultaneously by nesting the sets of ones.

## Limits

CHECKED. Heights $0,L,0$ cost $\min(L,c)$, showing the direction and fee. Dropping the essential bar and using a path are important. I did not rederive the cited graded-root correspondence.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. A scalar history with ordered heights is available along a loop, but the energy of an optimized binary labelling does not bound the signed gauge sum.
- Degree-one Floer rank monotonicity (2026-12-29) · PROVED application in the paper for Seifert rational homology spheres. ARGUED extension would need a path model for a broader class.
