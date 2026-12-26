---
name: Permutation orbit rounding by Haar rotation
does: Replaces a Euclidean ball in a Gaussian bilinear maximum by one fixed permutation orbit at an explicit Wasserstein cost.
use_when: At the quadratic moment boundary sparse optimizers obstruct uniform coordinate truncation.
kind: comparison
field: Random matrices
status: proved
checked: CHECKED by Codex for the rotation conditional on the unrestricted optimizer and the cost formula
source: https://arxiv.org/pdf/2612.41302#page=48 (§6.9.2, Lemmas 6.16–6.17, pp. 48–49)
found: 2026-12-26
---

## Statement

**PROVED.** Let $G$ be an $m\times n$ matrix of independent standard real Gaussians, $\Omega\subset\mathbb R^m$ nonempty compact, $B$ the Euclidean ball of radius $\sqrt n$ in $\mathbb R^n$, and $\|v\|_2=\sqrt n$. Let $F(S)=\mathbb E\max_{x\in S,y\in\Omega}\langle Gx,y\rangle$. With $U$ uniform on $\partial B$ and $\nu_x$ the empirical coordinate law,
$$c F(B)\le F(\{v_\pi:\pi\in S_n\})\le F(B),\qquad c=1-\tfrac12\mathbb E W_2^2(\nu_v,\nu_U)\in[0,1].$$
Choosing a bounded empirical approximation to a truncated, renormalized standard normal makes the loss vanish in the successive large-dimension and large-truncation limits.

## Why it works

**CHECKED.** The optimal coupling pairs sorted entries, so $c=n^{-1}\mathbb E\max_\pi\langle v_\pi,U\rangle$. Fix $G$ and choose $y_*$ maximizing $\|G^\top y\|$. Apply an independent Haar rotation to $G^\top y_*$ and optimize the permutation. The conditional value is $c\sqrt n\|G^\top y_*\|$. Reoptimizing $y$ only helps. Right invariance restores the original law. For the limit write $U=\sqrt n\,g/\|g\|$ and use empirical second-moment convergence.

## Limits

This is in expectation and needs rotation invariance on the rounded side. It does not establish universality for non-Gaussian entries. I did not verify the global variational formula.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for direct link replacement. Independent gauge rotations do not give a full orthogonal rotation of all coordinates of the maximizing vector.
