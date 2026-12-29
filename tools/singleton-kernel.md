---
name: Propagating a minimal defect to compute determinant order
does: Identify the kernel and first nonzero determinant order of a compressed product of commuting projections.
use_when: Local joins exchange neighboring defect labels and forbid adjacent minimal defects.
kind: algebraic
field: Transfer matrices
status: proved
checked: CHECKED by Codex on the two-endpoint cancellation and derivative pairing.
source: https://github.com/ElBumdeminGo/potts-strip-determinants/blob/ba209e0da573131272e883bacf8f3fc1827f4df0/note.pdf §§2, 5–6, pp. 2 and 5–6, equation (8)
found: 2026-12-28
---

## Statement

PROVED in the square-strip calculation. The following are the algebraic hypotheses used. Work over $\mathbb R$ or $\mathbb C$ in finite dimension, $L\ge2$. Let $H=\prod_{i<L}(I-J_i)$ for commuting idempotents $J_i$, $W=\mathrm{im}\,H$, and let $E_j(q)$ be commuting idempotents analytic near one. At one write $D_j=E_j(1)$. Require $J_i$ commute with $D_j$ off endpoints $i,i+1$, and $D_jJ_iD_j=D_j$ at either endpoint. Let $Q_S(q)$ be the product of $E_j$ on $S$ and $I-E_j$ elsewhere. At one write $O=Q_\varnothing$, $Q_i=Q_{\{i\}}$. If $\dim W=\operatorname{rank} O+\operatorname{rank} Q_1$, then
\[
 T(q)=H\prod_{j=1}^L(qE_j(q)-I)|_W,\qquad
 \dim\ker T(1)=\operatorname{ord}_{q=1}\det T(q)=\operatorname{rank} Q_1.
\]
For square chromatic strips use the rooted partitions and detachments of [the matching sweep](matching-sweep.md), all path joins, $E_j(q)=D_j(q)/q$. The rank is the width $L-1$ count with no unmarked singleton.

## Why it works

In $W\cap\ker O$ take a nonzero component $x_S=Q_S x$ of smallest cardinality. Project $J_i x=0$ to it. If both endpoints belong to $S$, all other terms vanish by minimality and $D_iJ_iD_i=D_i$ gives $x_S=0$. With one endpoint, the component with both contributes zero because $Q_SJ_iD_i=Q_S$ when $i\in S$, and the other endpoint is excluded. Thus $x_S=-Q_SJ_ix_{S'}$ for the swap. All sets of that size communicate by swaps, forcing size one. Therefore $Q_1$ is injective there and is an isomorphism by dimensions. Transpose the argument to get the dual isomorphism and injectivity of $H$ on $\mathrm{im}\,O$.
 
CHECKED the two swap relations give $y^tQ_ix=y^tQ_{i+1}x$ for right and left kernel vectors. Differentiating $O(q)^2=O(q)$ puts $O'(1)x$ in $\mathrm{im}\,O$, killed by $y^t$. Thus the derivative pairing is $(-1)^{L+1}L y^tQ_1x$, perfect by the two isomorphisms. In a kernel-complement basis the off-diagonal Schur correction is second order, so each missing rank contributes just one zero.

## Limits

Without the dimension identity the swap argument gives only an injection. Positive characteristic dividing $L$ can destroy the derivative. I did not check the paper’s auxiliary computations.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED possible test only for finite projection models. Compute $D_jJ_iD_j$ on two adjacent plaquette constraints first. Haar averaging and Wilson multiplication generally give another operator. Even a determinant order is not a trace estimate.
