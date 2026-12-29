---
name: Separating finite flips with square-summable characters
does: Build a subgroup of parity tests detecting every finite flip while keeping the squared mean cost summable.
use_when: Full Fourier separation is needed in a biased product space but a trace comparison requires small coefficients.
kind: construction
field: Operator algebras
status: proved
checked: Codex checked separation and the sum over all products including cancellations.
source: https://hexagonmath.org/2612.06603v1 §3 construction of the subfactor in the core
found: 2026-12-26
---

## Statement

PROVED in §3 for alternating biases. CHECKED in this form. For independent bits $Y_n$ indexed from 1 with $|\mathbb E(-1)^{Y_n}|\le1/2$, choose pairwise disjoint finite $J_k\subset\{k+1,k+2,\ldots\}$ of size $k+1$. Let $\Lambda$ be generated under symmetric difference by $b_k=J_k\cup\{k\}$. Every nonempty finite $g$ has odd intersection with some $b_k$, yet for $\chi_I=(-1)^{\sum_{i\in I}Y_i}$,
$$\sum_{I\in\Lambda}|\mathbb E\chi_I|^2\le\prod_{k\ge1}(1+4^{-k})<\infty.$$

## Why it works

CHECKED. Take $k=\max g$. The tail misses $g$. In a product indexed by finite $D$, the disjoint tails contribute $\sum_{k\in D}(k+1)$ positions and the heads can delete at most $|D|$. Independence gives the product estimate. Thus commutation with the tests kills every nonidentity flip coefficient, while the mean functional is a vector functional in the trace basis.

## Limits

Requires control of every product, not just individual means. In the operator application one also needs ergodicity to make invariant coefficients constant and a faithful representation to pass to the finite algebra. Those structural inputs were not independently reconstructed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a uniform detector. On flips of the last coordinate of a finite box the prescribed tail can leave the box. Wilson loops also lack product independence. No gap inference.
