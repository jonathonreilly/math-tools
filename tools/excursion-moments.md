---
name: Finite certification of hidden excursions
does: Certify every return moment after replacing a hidden network using a finite test on its visible span.
use_when: The exterior is known and the new interior may have arbitrarily many invisible degrees of freedom.
kind: local-to-global
field: Inverse problems on graphs
status: proved
checked: CHECKED by Codex by deriving the block resolvent identity and testing one fewer moment.
source: https://arxiv.org/pdf/2612.40971v1 — §§5.2–5.4 and 6, Lemmas 5.1 and 6.2
found: 2026-12-26
---

## Statement

PROVED for graph walks. CHECKED in the following block form. On a known finite-dimensional exterior $Y$ and a finite hidden space $X$, take a self-adjoint block matrix
$$ T=\begin{pmatrix}B&Z^*\\ Z&A\end{pmatrix},\qquad M_k=Z^*A^kZ. $$
Let $r$ bound the dimension of the span of $A^j ZY$, $j\ge0$. Replace $X,A,Z$ by any finite self-adjoint realization with the same exterior block. If $M_0,\ldots,M_{2r}$ match, every $M_k$ and every exterior compression of $T^k$ matches. No dimension bound on the replacement is required.

For a subdivided undirected network use the symmetric normalized adjacency with edge multiplicity divided by the geometric mean of the endpoint degrees. The hidden excursions have exactly $k$ inner edges between exit and re-entry. Known degree factors at the ports can be removed on both sides.

## Why it works

The block Gram matrix of levels $0,\ldots,r$ has blocks $M_{i+j}$. The first $r$ levels already span the reference orbit, since a single stalled growth step forces invariance. The same linear relations hold through level $r$ for the replacement, including the relations that express its last level in earlier ones. The resulting isometry intertwines the shifts. If $r=0$, $M_0=0$ forces both couplings to vanish.

CHECKED. Elimination gives the exterior generating function
$$ (I-zB-z^2\sum_{k\ge0}z^kM_k)^{-1}. $$
With $r=1$, a spectral unit atom at zero and two equal atoms at $\pm1$ agree through order one and disagree at two. The last norm check matters.

## Limits

Exact data and symmetry are essential to the Gram argument. Unseen orthogonal modes can alter the full trace. This checks the replacement criterion only, omitting the paper's geometric enumeration and reconstruction of the response from waves.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, failed for a full trace. Add a decoupled eigenvalue arbitrarily near the vacuum. Every port moment survives and the gap can collapse. A cyclicity proof or a separate tail bound would be needed even with exact stabilization.
