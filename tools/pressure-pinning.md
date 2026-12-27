---
name: Pinning a rescaled pressure response
does: Gives a first-order lower bound on pressure lost by a small positive deletion of ferromagnetic couplings.
use_when: A comparison inequality only controls fields at least as large as the perturbation and one needs the response at zero.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED the factor two, normal-family argument and direction of the bound. The paper credits an earlier proof.
source: https://hexagonmath.org/pdf/2612.06862v1 Yan Ru Pei, Lemma 3.2 and steps 1–6, pp. 5–6.
found: 2026-12-24
---

## Statement

**PROVED / CITED.** Let $`K_d\ge0`$ for $`d\ge1`$ be summable translation-invariant pair couplings in an Ising chain, counted once per unordered pair in the log weight. Let $`p_K(h)`$ be infinite-volume log partition function per site in field $`h`$, $`m_K`$ the plus-state magnetization at zero. For $`0\le D_j\le K`$ with masses $`\ell_j=\sum_d D_j(d)>0`$ tending to zero, $`p_K(0)-p_{K-D_j}(0)\ge m_K^2\ell_j-o(\ell_j)`$. No escape of the deleted mass to large distances is needed for this direction.

## Why it works

**PROVED.** Write $`H_j=K-D_j`$. The missing conditional field is at most $`2\ell_j`$. Comparison pins $`M_{H_j}(2\ell_j z)`$ between $`M_K(2\ell_j(z-1))`$ and $`M_K(2\ell_j z)`$ for real $`z\ge1`$. Lee–Yang yields analytic functions with nonnegative real part for $`\Re z>0`$, bounded at $`1`$. Normality and uniqueness extend the limiting constant $`m_K`$ to every fixed $`z>0`$. Interpolate the couplings at field $`2\ell_j`$, use the ferromagnetic correlation bound, then integrate the magnetization difference back to zero.

## Limits

**ARGUED.** There is no uniform remainder rate from this compactness argument. It yields the lower direction and uses ferromagnetic order plus a common complex domain.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** A seam interpolation would require both the sign and a zero-free domain uniform in volume. Even their presence would leave the signed $`D^{-4}`$ error unpaid. Direct application fails the required precision.
