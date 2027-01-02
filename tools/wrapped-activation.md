---
name: Gaussian deconvolution of a periodic activation
does: Dominate linear exponential moments by an integer Gaussian comparison after smoothing periodic weights with random phases.
use_when: A Gaussian field has nonnegative cosine activities and uniformly visible harmonics on coarse cells.
kind: comparison
field: Constructive field theory
status: proved
checked: Codex checked the replicated kernel, deconvolution and noise cost by hand, assuming the coefficient floor
source: https://github.com/mengkunli-byte/sine-gordon-mass-gap/blob/069442d801df3d991b617be3f59d8ec550c93dbe/D3.pdf §§4.1, 4.3–4.4, pp. 19–21, proof of Proposition 8
found: 2026-12-26
---

## Statement

PROVED (comparison step). Let $Z\in\mathbb R^n$ be centred Gaussian with covariance $G>0$. Weight by $\prod_j W_j(2\pi Z_j)$, where $W_j(t)$ is the expectation over an independent centred Gaussian cell of $\exp\{\sum_a h_{ja}\cos(t+L_{ja})\}$, $h_{ja}\ge0$, $L_{ja}$ real linear forms on that cell, finitely many. For Fourier coefficients $w_{jk}$ assume $w_{jk}/w_{j0}\ge e^{-C k^2}$ for $k\ge1$. Take $s>0$ with $2\sum_{k\ge1} e^{-(s/2-C)k^2}\le1$, $v=s/(4\pi^2)$. If $Y$ on $\mathbb Z^n$ has weights proportional to $\exp[-y^\top(G+vI)^{-1}y/2]$, then for all real $F$
\[
 E_W e^{F\cdot Z}\le (E e^{2F\cdot Y})^{1/2} e^{v\|F\|_2^2}.
\]

## Why it works

CHECKED. For fixed phase shifts compare a shifted and unshifted experiment at $u+v'$ and $u-v'$. The Gaussian halves are iid. Each pair of activations has the form $\exp(2h\cos(Lu+t/2)\cos(Lv'+t/2))$, a positive semidefinite kernel. Against the difference of coshes, a product of two identical sinh factors times two, integration is a sum of squares. Hence shifting increases the normalized cosh. Average numerator and denominator separately using the nonnegative phase density $1+2\sum_{k>0} e^{-sk^2/2}(w_{j0}/w_{jk})\cos(kt)$ against normalized Haar.

The resulting weights condition $Z+\eta$, $\eta\sim N(0,vI)$ independent, to equal zero modulo one via its density. This sum now has law $Y$. Completing the square for $\eta$ shifts the periodized density, maximized at zero by Fourier positivity. Cauchy–Schwarz on $Z=Y-\eta$ gives the formula. Evenness turns cosh into the desired moment.

## Limits

PROVED in the paper for its cells by packing smaller boxes to supply first harmonics and using a separate high-order term for very large indices. I did not verify those uniform bounds, the preceding Gaussian covariance comparison or the entire mass-gap claim. A missing harmonic prevents this exact convolution. The $v$ penalty must remain bounded.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested as a cell comparison. First demand a positive two-copy factorization after gauge projection. The additive half-sum substitution is not a group change of variables for SU(2). Reject any use of Cartan variables which silently drops commutators. A U(1) comparison alone does not close the gap.
