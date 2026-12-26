---
name: Blaschke residues hiding every raw moment
does: Construct probabilities with opposite extreme contrasts and exponentially close moments simultaneously at all orders.
use_when: One proposes to defeat deterministic moment noise by taking higher powers.
kind: counterexample
field: Complex approximation
status: proved
checked: Codex checked the reciprocal expansion, residue size and central correction
source: https://hexagonmath.org/2612.08372v1 §7, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. On $[-1,1]$, minimize $\sup_{k\ge1}|\int x^k\,d(\mu_+-\mu_-)|/2$ over probabilities with $\int T_n\,d\mu_\pm=\pm1$, $T_n(\cos t)=\cos nt$. For $n\ge1$ the value is between $c2^{-n}/n$ and $Cn2^{-n}$ for absolute positive constants.

## Why it works

PROVED. Form $B(z)=\prod_{j=1}^{n-1}(z-x_j)/(1-x_jz)$ from $x_j=\cos(j\pi/n)$. CHECKED. Since $B(1/z)=1/B(z)$, partial fractions give $B(z)=C_0+\sum w_jz/(1-x_jz)$ with $w_j=1/B'(x_j)$. Inner boundedness controls every $\sum w_j x_j^k$ by one. Signs alternate by the ordered real roots. The numerator is $2^{1-n}U_{n-1}$ with $U_{n-1}(\cos t)=\sin(nt)/\sin t$, so its derivative magnitude at $x_j$ is $2^{1-n}n/(1-x_j^2)$. Near zero the denominator product is bounded below by $(1-|x_j|)^{n-1}\gtrsim1$. Hence variation is at least $c2^n/n$. For odd $n$ parity cancels mass. For even $n$ subtract $B'(0)$ from the central residue, preserving its sign for large $n$ and all positive moments. Orient and normalize the two parts. Enlarge constants for small degrees.

PROVED. Conversely use the same product on the zeros of $T_n$ multiplied by $2^{n-1}$. It separates the two extremal supports with margin one by opposite root pairing. On radius $1+\gamma/n^2$ the unscaled product is bounded for small absolute $\gamma$ since the sum of inverse endpoint distances is $O(n^2)$. Parseval and Cauchy–Schwarz give coefficient sum $O(n2^n)$ for the separator.

## Limits

Equal error budgets, exact mass and this specific contrast matter. The sharper finite-prefix assertions were not checked. Translation to a different interval mixes all powers.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, diagnostic only. A positive transfer operator has spectrum in $[0,1]$ after normalization. Squaring the nodes for even $n=2m$ gives opposite $T_m(2x-1)$ and controls all moments by the even subsequence. This defeats a generic noisy high-order contrast argument but says nothing about whether the Wilson theory realizes either law.
