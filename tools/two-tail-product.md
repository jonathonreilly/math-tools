---
name: Two bounds for a truncated zero convolution
does: Rules out a nonzero zero-convolution pair by bounding every product coefficient from both sides of the truncation.
use_when: Two weighted sequences have opposite slopes on long blocks and their full convolution cancels.
kind: rigidity
field: Operator theory
status: proved
checked: Codex checked the truncation rates and the Mahler measure contradiction
source: https://hexagonmath.org/2612.08090v2 §§1–3, localization lemma and proof of Theorem A
found: 2026-12-26
---

## Statement

**PROVED** in the shift construction. **CHECKED** standalone criterion. Let $h,g$ be real 1-Lipschitz functions on $\mathbb Z$, $\beta=256$, and $F_i,b_l$ complex sequences with $\|\beta^{h(i)}F_i\|_2,\|\beta^{-g(-l)}b_l\|_2\le1$. Suppose $\sum_{i+l=p}F_i b_l=0$ absolutely for every integer $p$. For unbounded positive integers $M$ suppose there are $0\le L\le M/16$ such that
$$h(i)\ge|i|-2L,\quad g(i)\le2L-|i|\quad(|i|\le M),\qquad h(i)-g(i)\ge2M-4L\quad(|i|\ge M).$$
Then one sequence vanishes identically.

## Why it works

**CHECKED.** Form $P,Q$ from indices in $[-M,M]$ by adding $M$ to exponents. In degree $2M+p$ a retained pair costs at most $\beta^{4L-|p|}$ after weighted Cauchy–Schwarz. The coefficient is also minus the omitted sum. At an outside index apply the gap, then pay $|p|$ to move to the other index. The better bound is at most $\beta^{4L-M}\le2^{-6M}$. Hence $\|PQ\|_\infty$ on the circle is at most $(4M+1)2^{-6M}$. For fixed nonzero coefficients $u,v$ of the factors it is at least $|uv|2^{-4M}$ by multiplicativity of Mahler measure and the coefficient bound $|[z^j]P|\le2^{\deg P}\mathfrak m(P)$ from root expansion. Reflecting interior roots bounds the measure by the circle supremum.

## Limits

**ARGUED.** The exact cancellation is essential, and growth must beat degree loss. In §1 testing every measurable cut of a bounded fibre intertwiner produces the zero convolution. This bypasses the tail classification in the library's backward-intertwiner criterion. I did not check all weight constructions or formal artifacts.

## Tried on

- **Yang–Mills (2026-12-26), untested as a cancellation test.** On a cut expand in representation labels and compare a retained sum to the outside part of an exact relation. Kill this proposal if the matching relation leaves a source larger than the required error, or the outer cost vanishes. An ordinary U(1) Fourier convolution would need the same estimates.
- **Invariant subspace problem (2026-12-26), scope limit.** The shift uses orthogonality to its entire commutant. Orthogonality to powers alone does not supply the measurable cuts.
