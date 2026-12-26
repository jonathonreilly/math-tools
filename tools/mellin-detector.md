---
name: Prescribed spectral nulls by Mellin detectors
does: Realizes critical-line zeros as zeros of a continuous spectral response with explicit finite-resolution scaling.
use_when: One wants to encode arithmetic in a probe while leaving the spectral generator unchanged.
kind: construction
field: Spectral theory and number theory
status: proved
checked: CHECKED by Codex for normalization, analytic continuation, null order and the full continuous spectrum
source: https://arxiv.org/pdf/2612.41296#page=1 (pp. 1–3, equations (1)–(12))
found: 2026-12-26
---

## Statement

**PROVED using CITED Mellin identities.** On $L^2(\mathbb R_+,dx)$ realize $H=-i(x\partial_x+1/2)$ by pulling back momentum with domain $H^1(\mathbb R)$ through $Uf(y)=e^{y/2}f(e^y)$. Take $D(x)=1/(N(1+e^x))$, $N^2=\log2-1/2$. For $s=1/2+it$ the normalized Mellin amplitude is
$$A(t)=(2\pi)^{-1/2}\int_0^\infty D(x)x^{s-1}dx
=\frac{\Gamma(s)(1-2^{1-s})\zeta(s)}{\sqrt{2\pi}N}.$$
Thus if the zeta zero at $t_0$ has order $m$, $a=A^{(m)}(t_0)/m!$, the spectral mass in a symmetric radius-$h$ window is $2|a|^2h^{2m+1}/(2m+1)+O(h^{2m+3})$. On any compact interval of positive length one may divide out the two nonzero prefactors and renormalize.

## Why it works

**CHECKED.** With $g=1/(1+e^x)$, $g^2=g+g'$. The alternating exponential expansion is absolutely integrable termwise for $\Re s>1$ and the integral extends holomorphically to $\Re s>0$. On the line $|2^{1-s}|=\sqrt2$ and gamma has no zeros. In the squared Taylor expansion the next odd term integrates to zero.

## Limits

Momentum still has spectrum $\mathbb R$. A response zero is neither an eigenvalue nor an interval free of spectrum. Removing gamma globally can destroy square integrability. No device or off-line zero claim checked.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED as a warning about scalar diagnostics. Restricting the detector to a band gives an actual missing interval for that vector while leaving the operator spectrum unchanged. It supplies no mass gap.
- Riemann hypothesis (2026-12-26) · ARGUED, detects on-line zeros only. It cannot decide whether any other zeros exist.
