---
name: Forcing both tails by tilting one mode per block
does: Proves two-sided unbounded support of an independent series from a divergent sum of single Fourier coefficients.
use_when: Higher harmonics share each base frequency and cannot be aligned independently.
kind: bound
field: Limiting distributions
status: proved
checked: Codex checked the finite tilt and obtained a quantitative probability bound
source: https://hexagonmath.org/2612.08070v1 §5, support proposition and first proof
found: 2026-12-26
---

## Statement

**PROVED** for squarefree blocks. **CHECKED** general form. Let $Y=b+\sum_d G_d(U_d)$ converge in $L^2$, with independent uniform phases $U_d$ on $[0,1)$, real mean-zero $L^2$ functions $G_d$, and $b\in\mathbb R$. Choose one nonzero integer $j_d$ per block. If $\sum_d|\widehat G_d(j_d)|=\infty$, then for every $A>0$ both $\Pr(Y>A)$ and $\Pr(-Y>A)$ are positive. With $S$ the sum of these absolute coefficients over a finite set of $m$ blocks, each probability for sign $\sigma=\pm1$ is at least
$$\frac{(S+\sigma b-A)_+^2}{4^m\,\mathbb E(\sigma Y-A)^2}.$$

## Why it works

**CHECKED.** Choose $\theta_d$ so the integral of $G_d(u)\cos(2\pi j_d u+\theta_d)$ equals the chosen absolute coefficient. Multiply the original law by the finite product $Q$ of $1+\sigma\cos(2\pi j_d U_d+\theta_d)$. Independence gives mass one, and $Q\le2^m$ permits passage to the $L^2$ limit. Thus $\mathbb E[(\sigma Y-A)Q]=\sigma b+S-A$. Restrict to the positive part, then apply Cauchy–Schwarz and the supremum bound. In the disk application the first harmonic has size $r_2(d)/(2\pi d^{3/4})$. For squarefree $d$, $r_2(dj^2)\le r_2(d)\tau(j^2)$ by the two-squares formula. Convergence would force $\sum r_2(k)k^{-3/4}<\infty$, contradicted by an inscribed square. Here $r_2$ counts ordered signed representations and $\tau$ counts divisors.

## Limits

**ARGUED.** Orthogonality of the summands alone need not make a product tilt normalized. Do not tilt infinitely many blocks. Passing from the deterministic sequence to the limiting law needs a separate approximation theorem, not checked in full.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** Independent Haar inputs cease to be independent under Wilson reweighting. A tilt giving a large mean could also cost exponentially in the number of plaquettes.
- **Gauss circle problem (2026-12-26), applied to limiting tails.** Quantitative large deviations would require controlling how many blocks are needed before $S$ exceeds the threshold.
