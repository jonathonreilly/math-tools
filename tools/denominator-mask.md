---
name: Forcing disagreement by integral basis shifts
does: Count unavoidable errors of a rational function by the directions where multiplication moves an integral basis too far.
use_when: A target permutes basis vectors up to powers of one prime.
kind: rigidity
field: Fourier analysis on finite sets
status: proved
checked: Codex by hand, checked the integral basis and primitive-vector argument
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000149-inner-product-not-in-ac0-parity/tex/count.tex#L23-L59 (Masking the errors and the exponent walk)
found: 2026-12-22
---

## Statement

PROVED for the Walsh example. CHECKED general form. Let $\Lambda$ be a full free $\mathbb Z$-module in $\mathbb Q^X$ for a finite set $X$, closed under pointwise products. Suppose $Ju_i=p^{-a_i}u_{\pi(i)}$ for a basis of $\Lambda$, permutation $\pi$, prime $p$ and integer exponents. If $p^w F\in\Lambda$, then $F$ disagrees with $J$ at least $\#\{i:a_i>w\}$ times for any integer $w\ge0$.

## Why it works

CHECKED. Otherwise combine the indicated vectors to vanish on all errors by solving fewer rational equations than unknowns. Clear denominators and divide out the common $p$-power to get $g$ with one coefficient prime to $p$. Then $Fg=Jg$, impossible since the right side has a coefficient outside $p^{-w}\mathbb Z$.

On each bit pair take the integer span of sign characters, with basis $1,2-4xy,2-2x,2-2y$ (unimodular from $1,2x,2y,4xy$). Multiplication by $(-1)^{xy}$ swaps the first two with factors $1/2,2$ and fixes the last two. On $m$ pairs the tensor basis thus gives $\sum_{k>m+w}\binom{2m}k$ forced errors for Fourier coefficients in $2^{-w}\mathbb Z$.

## Limits

Exact equality is essential. The counting proof does not establish the paper's stronger small-advantage estimate via Jordan blocks.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Continuous Wilson coefficients need an exact integral module. Even tiny real perturbations can destroy divisibility.
- Explicit matrix rigidity (2026-12-22) — ARGUED, untested. First test whether the proposed perturbation class preserves a common module. Rank alone gives no such control.
