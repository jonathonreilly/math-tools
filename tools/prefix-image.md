---
name: Recovering entropy from a projective image modulo a prime
does: Lower-bound random product entropy by the entropy of one visible label per step despite exact overlaps.
use_when: The first factor is only partly observable and the rest is cancellable once that factor is given.
kind: counting
field: Random matrix products
status: proved
checked: CHECKED the modulo-three lines and the entropy inequality by hand.
source: https://arxiv.org/pdf/2612.37168v1 pp. 3–4, deduction of Thm. 2 from Thm. 1
found: 2026-12-28
---

## Statement

PROVED in this six-map case. Choose independent uniform $R\in\{I,JS,(JS)^2\}$ and $D\in\{B,JBJ\}$ at each step, with
$$J=\begin{pmatrix}-1&1\\0&1\end{pmatrix},\quad S=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad B=\begin{pmatrix}2&2\\0&3\end{pmatrix}.$$
For the projective product $G_n=R_1D_1\cdots R_nD_n$, Shannon entropy in nats satisfies $H(G_n)\ge n\log 3$.

CHECKED general form. For iid finite-valued factors in a group, if a label $L$ of the first factor is recoverable from the product at every fixed positive length, $H(G_n)\ge nH(L)$.

## Why it works

CHECKED. Both choices of $D$ have image $\infty$ and kernel $-1$ over $\mathbb F_3$. The rotations fix $-1$ and cycle $0,1,\infty$. No partial product vanishes modulo three and the final image is $R_1\infty$. Equal projective products at equal length have integral lifts differing only by sign since determinants agree. Thus $H(G_n)=H(R_1)+H(G_n\mid R_1)\ge H(R_1)+H(G_n\mid R_1,D_1)$. Given the factor, left cancellation over the reals gives the entropy of the remaining independent product.

## Limits

Reduction identifies a label. Cancellation takes place before reduction. Losing the image into a later kernel breaks the test. CITED the absolute-continuity theorem is announced here with a sketch. I did not verify its companion proofs.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Haar link products lack the fixed integral representatives and a visible first label.
