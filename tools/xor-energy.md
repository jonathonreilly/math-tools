---
name: Parity-mask gain at fixed amplitudes
does: Certify or exclude energy improvement by a binary sign mask without optimizing every mask.
use_when: The sign on a matrix entry depends only on the XOR of its two labels.
kind: bound
field: Quantum chemistry
status: proved
checked: CHECKED by the reader, the grouped signs, conditional mean and a nonsaturating lower bound.
source: https://arxiv.org/pdf/2612.40258 §3, Proposition 1, p. 2 and §4.2, p. 3
found: 2026-12-26
---

## Statement

**PROVED** Let $A=D+V$ be real symmetric on a finite nonempty $L\subset\mathbb F_2^n$, $n\ge1$, with $D=\operatorname{diag}(d_x)$ and $V$ zero on the diagonal. For a real unit vector $f$, write $f_s(x)=(-1)^{s\cdot x}f_x$, $d_*=\min d_x$, $\delta=\sum f_x^2(d_x-d_*)$, and $b_g=\sum_{x+y=g}f_x f_y V_{xy}$ using ordered pairs. Then
\[
\delta-\sum_{g\ne0}|b_g|\le\min_s f_s^tAf_s-d_*\le\delta-\max_{g\ne0}|b_g|.
\]

## Why it works

**CHECKED** Group before taking absolute values. Force the sign at a largest nonzero group to be unfavorable to its coefficient. Conditional on that affine hyperplane every other nonzero character is balanced. The mean attains the upper bound, so fix remaining free bits one by one to keep the conditional mean from increasing. If all coefficients vanish there is no gain.

## Limits

The lower bound can be loose. Three equal positive coefficients on $g,h,g+h$ for independent $g,h$ cannot all take negative signs. Reoptimizing amplitudes changes the groups. I did not replay molecular experiments.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — For center-sign changes of a truncated transfer form, group matrix elements by parity difference first. Test whether a chosen sector is invariant and whether $\sum|b_g|$ clears the diagonal penalty. This is a variational search for a low state, giving an upper bound on its energy. It cannot by itself exclude light states.
