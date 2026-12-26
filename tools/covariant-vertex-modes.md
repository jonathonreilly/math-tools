---
name: Transport of vertex modes through a nonunitary orbital map
does: Turn a weighted orbital change into repeated identical blocks inside an auxiliary trace.
use_when: One-particle modes change nonunitarily but a shift intertwines the new orbitals and auxiliary conjugation.
kind: construction
field: Quantum many-body theory
status: proved
checked: CHECKED the inverse coefficient convention and ordered telescoping by hand.
source: https://arxiv.org/pdf/2612.39802v1 §§III B, V A–B (75)–(89), Appendix F
found: 2026-12-26
---

## Statement

PROVED, algebraic part in abstract notation. Suppose the stripped one-particle functions $f_s$ form a basis of a finite orbital space with weighted inner product $\langle f,g\rangle_\mu=\int\bar f g\,d\mu$ (positive definite), and $\phi_{k,x}=\sum_s f_s C_{s,kx}$ form an orthonormal basis. Let a field have expansion $V=\sum_s f_s W_s$ in auxiliary operators, with common normalization absorbed into $W$. Then the new field modes are
$$U_{k,x}=\sum_s (C^{-1})_{kx,s} W_s,\qquad (C^{-1})_{kx,s}=\langle\phi_{k,x}, f_s\rangle_\mu.$$
Take $L$ cells $0\le x<L$ and $b$ ordered orbitals $0\le k<b$ per cell. Assume an invertible $T$ with $TU_{k,x}T^{-1}=U_{k,x-1}$ for $x\ge1$, background factor $T^L$, and well-defined products and traces. For occupation bits $m_{xk}$ put $A_x(m)=\prod_{k=b-1}^{0}U_{k,x}^{m_k}$ in decreasing order. For any fixed insertion $X$,
$$\mathrm{Tr}\big[X T^L A_{L-1}(m_{L-1})\cdots A_0(m_0)\big]
=\mathrm{Tr}\big[X\prod_{x=L-1}^{0}(T A_0(m_x))\big].$$

## Why it works

CHECKED. For Gram matrix $G$ of the old modes, $C^*GC=I$ gives $C^{-1}=C^*G$. A bare adjoint would miss the weight. Substitute $A_x=T^{-x}A_0T^x$ and cancel powers between adjacent cells without permuting fermions. In the paper a common Gaussian and periodic modulation move into the squared weight, mixing only modes congruent modulo the cell size. The shift acts on whole cells.

## Limits

CITED starting conformal-field trace. The full auxiliary space may be infinite. Fig. 2 tests coefficient decay, with no uniform truncation theorem. I did not verify the CFT construction or convergence of truncated traces.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Try absorbing a changed single-slice weight into a translation-covariant basis. Reject a finite-rank proof if discarded singular values have uncontrolled total trace uniformly in lattice spacing. No such estimate here, so no current gap application.
