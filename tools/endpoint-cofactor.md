---
name: Relaxed endpoint filling for tree counts
does: Separate a core forest determinant from the price of uncovered vertices at a diametral pair.
use_when: Two marked nonadjacent vertices have disjoint neighborhoods and filling holes may violate a forbidden-subgraph constraint.
kind: bound
field: Extremal graph theory
status: proved
checked: Schur bound and extension to all missing attachments by Codex (hand check)
source: https://hexagonmath.org/2612.09513v1 §§3–4
found: 2026-12-29
---

## Statement

PROVED. In a finite connected simple graph let $x,y$ be distance three apart. Delete them to leave $H$ of order $m$, put $M=m+1$, $a=\deg x$, $c=m-a-\deg y$, and $F(H)=\det(I+L_H)$ for the combinatorial Laplacian. The number of spanning trees obeys
$$\tau(G)\le F(H)\frac{a(m-a)}{M}(1-1/M)^{[c>0]}.$$
CHECKED refinement. The exponent can be $c$. PROVED also, for $K_4$-free $H$ other than the balanced complete tripartite $T$, $F(H)\le F(T)e^{-2/M}$.

## Why it works

CHECKED. Temporarily join every uncovered vertex to $y$. In the cofactor deleting $y$, the blocks are $a,-w^T,-w,I+L_H$ where $w$ indicates neighbors of $x$. The inverse core block is identity on constants and at least $1/M$ on their complement. Subtract $a^2/m+a(m-a)/(mM)$ from $a$ in the Schur bound. Delete the added edges one at a time. Each subtraction from the current positive cofactor $Q$ multiplies its determinant by $1-(Q^{-1})_{zz}\le1-1/Q_{zz}\le1-1/M$. Connectivity persists because $G$ remains.

PROVED. Expand $\log F=(m-1)\log M-\sum_{\ell\ge1}\operatorname{tr}(L_{\bar H}^\ell)/(\ell M^\ell)$. At a vertex of complement degree $d>0$, tilt the local spectral law by $\lambda/d$. Its mean becomes $d+1$, so Jensen bounds the diagonal moment below by $d(d+1)^{\ell-1}$. Balance these degrees after removing the excess sum of at least two by Turán's theorem. The clique union $\bar T$ attains the bound, and the first moment alone pays $2/M$.

## Limits

The filled graph need not be eligible. The moment argument applies to the unchanged core. I did not check all extremal attachments.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, failed as a direct estimate. Even in a Gaussian determinant analogue one missing attachment pays only order $1/m$. Wilson interactions supply neither this cofactor nor a uniform count of defects.
