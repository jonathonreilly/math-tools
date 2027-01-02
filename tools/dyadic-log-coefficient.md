---
name: Dyadic extraction of a logarithmic coefficient with bounded remainder
does: Recover the coefficient of a resonant logarithm despite a bounded oscillating term at the same power.
use_when: The slope is unknown and the second-order regular coefficient need not converge.
kind: multiscale
field: High-density electron gas asymptotics
status: proved
checked: Codex expanded the stencil and bounded both endpoint errors by hand.
source: https://arxiv.org/pdf/2612.37249 §III, (10)–(14), p. 3
found: 2026-12-29
---

## Statement

PROVED. After subtracting known terms suppose $Y(r)=ar+br^2\log r+r^2e(r)$, $|e(r)|\le C$ for $0<r\le2r_0$. For $r_j=2^{-j}r_0$, $J\ge1$, put
\[
 B(r)=\frac{Y(4r)-6Y(2r)+8Y(r)}{8r^2\log2}.
 \qquad \left|\frac1J\sum_{j=1}^J B(r_j)-b\right|\le\frac{6C}{J\log2}.
\]

## Why it works

CHECKED. $Z(r)=(Y(2r)-2Y(r))/r^2=2b\log r+4b\log2+4e(2r)-2e(r)$. The stencil is $[Z(2r)-Z(r)]/(2\log2)$. Only the two endpoints survive averaging. Each endpoint error is bounded by $6C$. This is the useful addition to ordinary Richardson elimination.

## Limits

The individual values need not converge. An alternating remainder on the dyadic grid suffices. Absolute error at the smallest radius is amplified by order $4^J/J$ for fixed $r_0$. CITED · The paper takes the Mellin coefficient from earlier work with loop bounds and expansion hypotheses H1–H2. I did not check those hypotheses or the numerical integrations.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open for a short-distance coefficient in a fixed phase. Match the powers of the subtraction first. Test a bounded alternating remainder and an additional squared logarithm. The former averages out, the latter leaves a growing bias. No pointwise upper bound for the box defect follows.
