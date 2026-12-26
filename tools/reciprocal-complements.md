---
name: Reciprocal factor allocation and exposed-face peeling
does: Decide whether a Laurent polynomial is the top left entry of a prescribed length one-qubit signal word.
use_when: A unitary completion has an unknown off-diagonal entry with opposite inversion parity.
kind: algebraic
field: Quantum signal processing
status: proved
checked: Codex checked the sign, support centering and final block test by hand.
source: https://hexagonmath.org/2612.08239v1 §§1–3, projection theorem and greedy choice
found: 2026-12-26
---

## Statement

PROVED. Let $m\ge2$, $n\ge0$ integral, $P\in\mathbb C[a_1^{\pm1},\ldots,a_m^{\pm1}]$. Use arbitrary unit phases $D(u)=\mathrm{diag}(u,\bar u)$ alternating with $n$ gates $A(a_j)$, starting and ending with phases. $A(z)$ has diagonal $(z+z^{-1})/2$ and off-diagonal $(z-z^{-1})/2$. The following test is exact.

1. Require $|P(1)|=1$, $P(a^{-1})=P(a)$, $d_j=\max_{\mathrm{supp}P}|k_j|$, support in $d+2\mathbb Z^m$, and $n-\sum d_j$ even and nonnegative. Accept a surviving constant.
2. Write $P=a^{-d}p(a^2)$. Factor $p\bar p-y^d=l\prod f^{e_f}$ in $y$ over $\mathbb C$ with monic primes in one term order. Bar conjugates coefficients. Require $l>0$. Let $Jf$ be the monic normalization of $y^{\mathrm{multideg} f} f(y^{-1})$. Enumerate integers $0\le k_f\le e_f$ with $k_f+k_{\bar f}=e_f$, $k_{Jf}=k_f$. Keep $h=\sqrt l\prod f^{k_f}$ only if $y^dh(y^{-1})=-h$.
3. For each $Q=a^{-d}h(a^2)$, peel the row $(P,Q)$. On any positive-degree upper face $j$ require the full slices to satisfy $P_j^+=u^2 Q_j^+$ for some unit $u$ with nonzero $Q_j^+$. If none works reject this row. Right multiply by $D(\bar u)A(a_j^{-1})$, recompute degrees and require their sum to drop by one. Accept iff some row reaches $(u_0,0)$ with $|u_0|=1$.

## Why it works

CHECKED. In $1-PP^\star=QQ^\star$ (star combines inversion and bar), Laurent coordinate widths add over a domain. Inversion centers the complement and its odd sign makes $Q^\star=-\bar Q$, giving exactly the displayed factorization. A scalar phase of $Q$ is diagonal conjugation. PROVED. Merge adjacent signals across phases squaring to $\pm1$ into signed monomials. Each generic support direction now selects a unique path of rank-one projectors with nonzero intervening overlaps. If the final monomial misses axis $j$, perturbing its upper normal either way exposes opposite ratios on that face. Otherwise its last sign is fixed and a $j$ gate can be placed last. Inverse pairs pad the length.

## Limits

ARGUED. Absolute factorization and potentially exponentially many assignments remain. The norm identity alone does not synthesize a word. I did not check the bit bounds or ancillary implementation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. A Wilson transfer kernel need not admit a two-entry Laurent unitary completion.
