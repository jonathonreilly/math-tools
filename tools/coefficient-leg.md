---
name: Universal tensor powers with one coefficient leg
does: Transfer asymptotic rank bounds on binary integer tensors to uniform polynomial decompositions over arbitrary rings.
use_when: A separate decomposition for each specialization would lose uniformity over coefficients or characteristic.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked the multi-index restriction and order of limits
source: https://hexagonmath.org/2612.05934v1 §3, pp. 13–14
found: 2026-12-22
---

## Statement

PROVED reduction. Fix an order and a format $d_i\ge1$, $D=\prod d_i$. Suppose all binary nonzero tensors $B$ of this order satisfy $\log\widetilde R_{\mathbb Z}(B)\le T((\log\dim_i B)_i)$ with a continuous positively homogeneous $T$. Rank counts pure tensors over the stated ring. Asymptotic rank is the limit of rank to the reciprocal power on tensor powers grouped by leg. For the generic tensor $X$ in $D$ commuting variables let $L_m$ be the least length of an integer decomposition of its grouped $m$-th power with homogeneous degree-m coefficients on one designated leg only and constant integer vectors elsewhere. Then
$\lim_m L_m^{1/m}\le\exp T((\log d_i)_i)$.
Every such identity specializes to any commutative unital ring.

## Why it works

CHECKED. Attach an index $\alpha$ for the monomial to the chosen leg, storing $[X^\alpha]X^{\otimes m}$. Each coordinate was just one monomial, so this tensor $C_m$ is binary. Its rank is precisely $L_m$ by coefficient extraction in both directions. Adding exponent vectors on that leg restricts $C_m\otimes C_n$ to $C_{m+n}$. First fix $m$ and take powers of $C_m$. Submultiplicativity gives $\lim L_n^{1/n}\le\widetilde R(C_m)^{1/m}$. Only then send $m$ to infinity. The extra log width $\log\binom{m+D-1}{D-1}=o(m)$ disappears.

## Limits

This implication does not prove the assumed binary bound. The overhead need not be negligible if the format changes with the power. Coefficient heights and cancellation are uncontrolled.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. The regional alphabet changes with cutoff and no fixed-format norm budget follows.
- Matrix multiplication exponent (2026-12-22) · ARGUED. Useful for seeking a uniform decomposition across characteristics, but applying a worst-format estimate directly throws away matrix product sparsity.
