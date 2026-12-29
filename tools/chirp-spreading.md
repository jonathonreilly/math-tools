---
name: Balancing Fourier weights by products of quadratic phases
does: Construct a bounded real trigonometric polynomial with squared Fourier magnitudes tracking a single linear projection.
use_when: A later stationary-phase calculation fixes the widths in advance as absolute projections of frequencies.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, one vanishing factor per frequency, normalization and preservation of nonparallelism
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ultraflat-real-Littlewood-polynomials-October-5-2026/ultraflat-real-littlewood-polynomials.pdf §§2–4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Asymptotically-minimal-maxima-of-real-Littlewood-polynomials-September-23-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nearly-minimal-maxima-and-positive-minima-of-Littlewood-polynomials-October-5-2026/littlewood-lower-envelope.pdf §2
found: 2026-12-26
---

## Statement

**PROVED** For \(0<\delta<1/100\) some real polynomial \(F=\sum_{a\in A}c_a e^{2\pi i a\cdot y}\) on a torus of dimension \(m\ge2\) and \(v\in\mathbb R^m\) satisfy \(\|F\|_\infty\le1+\delta\). The support consists of at least two nonparallel pairs \(\pm a\), with no parallels between pairs. For \(w_a=|a\cdot v|>0\),
\[
 ((1-\delta)/(1+\delta))^3\le\sum_Aw_a\le(1+\delta)^{-1},
 \qquad 1+\delta\le |c_a|^2/w_a\le (1+\delta)^3/(1-\delta)^2 .
\]

## Why it works

**CHECKED** Start at zero and iterate \(P\mapsto P+(1-P^2)\cos(2\pi y_{\rm new})/2\). This stays in the unit ball, adds at least \((1-\int P^2)^2/8\) to the squared norm and keeps last nonzero frequency coordinates equal to \(\pm1\). Stop with energy at least \(1-\delta\) after at least two steps. For old coefficients \(b_s\) and generic \(\gamma\), put \(\rho_s=|s\cdot\gamma|\). For each of the \(D\) representative directions \(s_j\), choose \(W_j^0\) perpendicular only to it among them. Perturb to \(W_j^0+\tau W_j^1=W_j\), choosing
\[
 s_j\cdot W_j^1=|b_{s_j}|^2/(\rho_{s_j}\prod_{l\ne j}|s_j\cdot W_l^0|).
\]
Exactly one small factor makes \(\prod_j|s\cdot W_j|\) relatively \(\delta\)-close to \(\tau|b_s|^2/\rho_s\) simultaneously.

**PROVED** Translate the old variable by \((T/2)\sum W_j z_j^2\) and multiply by common smooth cutoffs in \((-1/2,1/2)\) of squared mass near one. For each \(\beta=s\cdot W_j\) the corresponding chirp has normalized Fourier coefficients bounded by \(1+o(1)\) on \(L_\beta=2\lfloor T|\beta|/2\rfloor+1\) centered modes and summable exterior error \(O(T^{-1})\). Scale down slightly and apply [defect-rounding](defect-rounding.md) after Parseval. This approximates each cut-off factor to arbitrary fixed uniform accuracy with coefficient moduli \(1/\sqrt{L_\beta}\). Use conjugate choices for \(-\beta\) and choose errors small enough for the finite product and sum.

## Limits

**CHECKED** The box over \(s\) has \(n_s=\prod L_\beta\) modes, relatively \(\delta\)-close to \(T^D\prod|s\cdot W_j|\) for large \(T\). Each gets magnitude \(|b_s|/\sqrt{n_s}\). With \(v=(\gamma,0)/(\tau T^D(1+\delta)^3)\) this gives both displayed bounds. Projection onto old coordinates rules out extra parallels. Dimension and \(T\) can be enormous. The earlier truncation without rounding gives only an upper coefficient bound. I did not audit uniform stationary phase in full.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. Adding one auxiliary coordinate per direction would require a cutoff-independent bound on the number of directions.
