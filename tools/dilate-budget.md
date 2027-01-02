---
name: Clipped covers from dilated prime weights
does: Convert upper bounds on weighted exceptional primes into a lower density for the complement.
use_when: The weight vanishes near zero or loses sensitivity just where exceptional primes could concentrate.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED the clipping inequality and normalization by partial summation.
source: https://arxiv.org/pdf/2612.36233v2#page=17 PDF p. 17, §7, finite scales lemma and §8, joint profiles
found: 2026-12-28
---

## Statement

**PROVED.** Let $A$ be a set of primes. Suppose for each of finitely many nonnegative compactly supported Lipschitz profiles $F_i$ on $[0,\infty)$,
$$\sum_{p\in A} F_i(p/n)\log p\le(R_i+o(1))n$$
as integer $n\to\infty$. Choose finitely many triples $(i_j,\mu_j,y_j)$ with $\mu_j>0$, $y_j\ge0$. For $H(t)=\sum_j y_j F_{i_j}(t/\mu_j)$ the lower relative density of primes outside $A$ is at least
$$\int_0^1\min(1,H(t))\,dt-\sum_j y_j\mu_jR_{i_j}.$$

## Why it works

**CHECKED.** At $n=\lfloor\mu_j x\rfloor$ the argument error for $p\le x$ is $O_{\mu_j}(1/x)$. Drop larger primes and add the weighted bounds. Pay for the uncovered portion $(1-H)_+$ using all primes. The prime number theorem (CITED) converts that continuous weight to its integral. Removing $p<x/(\log x)^2$ costs a vanishing proportion, and on the remainder $\log p/\log x\to1$ uniformly. For polygonal profiles, split at breakpoints and crossings of height one to evaluate each trial cover.

## Limits

Count excess coverage only once while paying every budget in full. A growing family requires new uniform error bounds. The optimized arithmetic profiles and their numerical certificates were not replayed.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. A sparse set of successful cutoffs could suffice, but the available anchor bounds the pressure by a large constant and supplies no budget on exceptional cutoffs.
- Density zero of base-two Wieferich primes (paper §1). CHECKED · With a fixed family and $\alpha=\min(1,\min_i R_i/\int_0^\infty F_i)>0$ over nonzero profiles, this lower-density certificate cannot exceed $1-\alpha$. The expenditure is at least $\alpha\int_0^\infty H\ge\alpha\int_0^1\min(1,H)$. Optimizing more dilates alone cannot reach density one for the complement. ARGUED · Look for new profiles with cost per unit integral tending to zero.
