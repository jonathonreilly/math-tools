---
name: An alternating half-mesh saddle with a simple pole
does: Extracts an endpoint constant from an alternating singular sum with errors smaller than every fixed power.
use_when: The saddle has Gaussian width, the regular amplitude is even and the sampling points are half a lattice step off zero.
kind: bound
field: Asymptotic analysis of quantum invariants
status: proved
checked: CHECKED by Codex the normalization, derivative cost and tail replacement. The upstream uniform saddle expansions were not independently checked.
source: https://arxiv.org/pdf/2612.41433 §6, Lemma 6.4 and proof of Theorem 1.3, pp. 19–20
found: 2026-12-26
---

## Statement

PROVED. For \(\epsilon,b>0\) let \(f\in C_c^\infty(-\epsilon,\epsilon)\) be even and let the smooth even real phase \(\psi\) there satisfy \(\psi(0)=0,\ \psi(u)\le-bu^2\). With \(u_a=(a+1/2)/r\), terms outside the support taken as zero, for each \(L>0\) as \(r\to\infty\)
\[
 \sum_{a\ge0}\frac{(-1)^a}{a+1/2} f(u_a)e^{r\psi(u_a)}
 =\frac{\pi}{2}f(0)+O_{L,f,\psi}(r^{-L}).
\]

## Why it works

CHECKED. Set \(G(s)=f(s/r)e^{r\psi(s/r)}\), extended by zero. Pair the half-integers using evenness. Since \(\sin(\pi s)/s=\tfrac12\int_{-\pi}^{\pi}e^{is\xi}\,d\xi\), the sum is
\[
 \tfrac14\sum_{\nu\in\mathbb Z}(-1)^\nu
 \int_{2\pi\nu-\pi}^{2\pi\nu+\pi}\widehat G(\xi)\,d\xi,
 \qquad \widehat G(\xi)=\int e^{-is\xi}G(s)\,ds
\]
by shifted Poisson summation (CITED). Scaling \(s=\sqrt r\,v\), each \(v\)-derivative is bounded by a fixed polynomial in \(|v|\) times \(e^{-bv^2}\). Thus \(\|G^{(j)}\|_1=O_j(r^{(1-j)/2})\). Integration by parts \(j>2L+1\) times makes the absolute Fourier tail outside \([-\pi,\pi]\) negligible. Replacing all signs by plus now costs that tail twice at most. Fourier inversion gives the factor \(\pi/2\).

## Limits

Keep the first correction as a smooth even amplitude if possible. An arbitrary pointwise \(O(1/r)\) amplitude error can match the alternating signs and cost \((\log r)/r\). An odd part destroys the pairing. Constants depend on derivatives.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for signed half-integer character sums. Look for a center insertion, a true half-mesh pole and an even envelope with uniform rescaled derivatives. A raw untwisted positive trace lacks the alternating sign, and replacing it by a twisted trace would require a separate comparison.
- Turaev–Viro volume conjecture (2026-12-26) — PROVED in the source for two examples using this step. ARGUED open use elsewhere. Reject the single-saddle calculation if another maximum of equal height lies outside the cutoff.
