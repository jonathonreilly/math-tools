---
name: Boundary leakage of a sampled window kernel
does: Bound the loss of a double integral at a sharp boundary by a first moment of squared Fourier tails.
use_when: Absolute summation of sample tails costs an extra logarithm in a second-moment argument.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex derived a replacement estimate using Bessel bounds and weighted tails. The printed last bound loses a logarithm.
source: https://arxiv.org/html/2608.13637v2 Proposition 5.2, equations (5.3)–(5.9), with an independent repair here
found: 2026-12-22
---

## Statement

**CHECKED** replacement for the exterior term in §5.2. Take the [sampling setup](bilinear-window.md) with $L\ge2$, $\|\phi\|_\infty\le1$, $I=[t,t+T]$ and any subset $J$ of grid indices in $I$. Write $K(s,u)=\sum_{k\in J}f(s-\alpha_k)f(u-\alpha_k)$. Put $A=\int |f|^2$ and $B=\int |x|\,|f(x)|^2\,dx$. Then
\[
 \iint_{s\notin I,\ u\in\mathbb R}|K(s,u)|^2\,du\,ds
 \le 2\pi L(A+LB/(2\pi)).
\]
For the paper's $|f(x)|\lesssim\min(L,1/|x|,1/x^2)$ this is $O(L^2\log L)$.

## Why it works

**CHECKED.** Freeze $s$. The Fourier-side sum is $\phi$ times a trigonometric polynomial with orthogonal frequencies on its support interval. Plancherel bounds its squared norm after transformation by $2\pi L\sum_{k\in J}|f(s-\alpha_k)|^2$. Change variables to $x=s-\alpha_k$. For each signed displacement $x$, at most $1+L|x|/(2\pi)$ centers can cross the corresponding endpoint. Integrate once.

## Limits

For $I=[T,2T]$, $L=\log(T/2\pi)$ and the paper's weight $|\nu(s)|\le B_0+\log^+(|s|/(4T))$, $B_0\asymp\sqrt T$, first restrict to $|s|,|u|\le4T$ and pay $2B_0^2$ by symmetry. Outside this square, if $|s|>4T$ then $|K|^2\lesssim |J|\,|s|^{-4}\sum_k|f(u-\alpha_k)|^2$. Weighted integration costs $O(|J|^2 B_0^2 L/T^3)$ since the log tail is integrable against the fourth power. With $|J|=O(TL)$ both contributions fit $O(TL^3\log L)$ before normalization. The displayed absolute estimate at the end of the source proof is of order $TL^4\log L$ and alone does not yield its stated error. The interior term is separate.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open as a diagnostic.** For a translation-invariant squared boundary kernel, replace the crossing count by the number of lattice translations crossing a face. Test its normalized first moment. A divergent moment or a remaining uncompensated area factor kills a direct $O(1)$ free-energy estimate.
