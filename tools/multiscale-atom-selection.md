---
name: Selecting exact tensor rank by multiscale ball averages
does: Separates the least number of atoms, their least total mass and a logarithmic tie breaker.
use_when: Near-colliding atoms or diverging coefficients defeat a single smoothing scale.
kind: multiscale
field: Real tensor decomposition
status: proved
checked: CHECKED by Codex by deriving the split penalty and the border-rank example.
source: https://hexagonmath.org/2612.08200v1, Section Choosing products with a continuous functional, minimizer lemma and selection theorem
found: 2026-12-26
---

## Statement

PROVED. Let $0\ne T$ be a tensor in a finite-dimensional real Euclidean three-factor tensor product $V$. On the compact set of unit simple tensors take finite positive measures with first moment $T$, mass $H$. Write $R$ for real tensor rank, $H_*$ for minimum mass among $R$-atom formulas and $L_*$ for minimum $\sum_{i=1}^R\log w_i$ of positive weights at those two optima. For $0<p<1$ put
\[
E_s=|B_s|^{-1}\int_V\mu(B_s(x))^p\,dx,\qquad
G_p=\sqrt p H-1+\left(\int_0^1\frac{pt^{p-1}}{1+E_{pt}}\,dt\right)^{-1}.
\]
For all sufficiently small $p>0$ **every global minimizer** has exactly $R$ atoms. The minimum is $R+\sqrt p H_*+pL_*+o(p)$. Weak limits as $p\downarrow0$ attain all three optima.

## Why it works

Translated ball masses determine all moments by triangular expansion. Strict concavity and a moment-preserving perturbation thus cap minimizers at $D=\dim V$ atoms. CITED semialgebraic power bounds separate $T$ from shorter bounded-mass formulas by $c(1+H)^{-K}$ and allow near-exact compact tuples to be corrected at cost $O(q^\theta)$ in parameters for residual $q$. First the mass term gives $H=O(p^{-1/2})$. Radii below $p^L$ for large fixed $L$ carry probability $1-O(p|\log p|)$ and must retain $R$ substantial clusters by the separation bound. This sharpens the mass bound to $O(1)$.

CHECKED a satellite of mass $w$ at distance $d$ from a heavier anchor in its radius-$p$ cluster splits off below radius $d/(2D)$. Its extra cost is at least $(2-2^p)w^p$ there by concavity, with scale probability $(d/(2Dp))^p$. Bounded scan denominators preserve a constant fraction. With finitely many satellites and discarded tail mass this pays order $q^p$ for the collapse error budget $q$. For small $p<\theta$ correction is cheaper, forcing exact separation. Expand the separated powers to get the tie breaker.

## Limits

No effective threshold or global solver. CHECKED the sum of three placements of $f$ in $e^{\otimes3}$ for orthonormal $e,f$ has only one rank-one slice direction yet is the limit of two opposite cubic powers divided by $2h$ with error $h^2 f^{\otimes3}$. A fixed scale can hide this divergence. I did not check the full compactness estimates or GPU tests.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test any compressed Wilson tensor proposal for collapsing directions with increasing total mass. Constants depending on the dimension and the tensor prevent passing to finer lattices directly. No uniform estimate obtained.
- Matrix multiplication exponent (2026-12-26) — ARGUED distinguishes exact formulas from degenerations at fixed size. Test whether a proposed optimization supplies global certificates with a scale uniform in size. Open.
