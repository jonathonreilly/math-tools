---
name: Integral spectral filtering with synchronized power sums
does: Kills unwanted eigensystems exactly while preserving a prescribed valuation of the exponent and using each label once.
use_when: A trace expansion constrains the prime support and denominators must be units.
kind: algebraic
field: Hecke algebras and quadratic class groups
status: proved
checked: CHECKED by Codex by the residual root-order argument, including repeated roots.
source: https://hexagonmath.org/2612.08206v1, Sections A nonzero Eisenstein tangent and synchronized homogeneous lifts, and The exact homogeneous spectral annihilator, Exact annihilator proposition
found: 2026-12-26
---

## Statement

PROVED in the Hecke setting. CHECKED algebraic form. Let $\mathcal O$ be the valuation ring of a finite extension of $\mathbb Q_\ell$, $\ell\ge5$, with maximal ideal $\mathfrak m$. On a finite simultaneous eigenspace decomposition let commuting $T_s$ have eigenvalues $a_s(g)\in\mathcal O$ and let $s$ be integer labels prime to $\ell$. All wanted systems satisfy $a_s(g)\equiv 1+s\bmod\mathfrak m$. For each unwanted $f$ require a distinct label $s_f$ violating that congruence on $f$.

For any integer $k\ge1$ one can choose a single odd $n>0$ with $v_\ell(n)=k$. Write $D_0=2,D_1=X,D_j=XD_{j-1}-sD_{j-2}$ and $b_f=D_n(a_{s_f}(f),s_f)$. The product
\[
\prod_f\frac{D_n(T_{s_f},s_f)-b_f}{1+s_f^n-b_f}
\]
has unit denominators, kills every unwanted component, is congruent to one on wanted components, and is exactly one at $T_s=1+s$. Expansion uses each labeled power-sum block at most once.

## Why it works

Use the lcm $M$ of $2,\ell-1$ and orders of every residual root of $X^2-a_s(g)X+s$ at the selected labels. These roots are nonzero in finite residue extensions, so $\ell\nmid M$. Take $n\equiv1\bmod M$ and $n\equiv\ell^k\bmod\ell^{k+1}$. CHECKED the recurrence evaluates to $\alpha^n+\beta^n$ even at a double root, hence preserves the residual sum while the unwanted scalar is subtracted in characteristic zero.

## Limits

The filter is a unit on each wanted branch and can fail to be idempotent. Nilpotent blocks could survive. The labels are distinct, their numerical powers need not be squarefree. CITED the paper uses Lang–Wake and Jones. I did not verify the automorphic comparison, trace multiplicities or global class-group result.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A Wilson transfer spectrum need not have finitely many unwanted systems with integral separating labels. Even an exact finite projector would need a cutoff-uniform norm estimate.
