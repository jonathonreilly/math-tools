---
name: Separating a divided difference from memory history
does: Compute the second formal time-local coefficient of a stationary Volterra equation including coincident frequencies.
use_when: A resonant derivative is visible but a generator evaluated at shifted frequencies may omit history.
kind: algebraic
field: Open quantum systems
status: proved
checked: CHECKED by hand, coincident derivative and independent constant-kernel solution
source: https://arxiv.org/pdf/2612.35782v1 Theorem 1, Eqs. 4–10 and supplement S12–23, PDF pp. 1–2 and 10–11
found: 2026-12-26
---

## Statement

PROVED ([Theorem 1](https://arxiv.org/pdf/2612.35782v1#page=2)). In finite dimension let \(H=\sum bP_b\) be self-adjoint and \(J\) a locally integrable matrix kernel. For \(\dot U=-iHU+\epsilon\int_0^t J(s)U(t-s)\,ds,\ U(0)=I\), put \(\Sigma_t(z)=\int_0^t J(s)e^{izs}ds,\ \Delta_{t,r}=\Sigma_t-\Sigma_r\). Write \(\Sigma_t[b,c]=(\Sigma_t(b)-\Sigma_t(c))/(b-c)\), using the derivative at equality. In the formal expansion of \(\dot U U^{-1}\) the first two coefficients after \(-iH\) are
\[
 D_1=\sum_b\Sigma_t(b)P_b,\quad
 D_2=\sum_{b,c}\left(i\Sigma_t[b,c]P_c\Sigma_t(b)P_b+
 \int_0^t e^{-i(c-b)s}\Delta_{t,t-s}(b)P_c\Delta_{t,s}(c)P_b\,ds\right).
\]

## Why it works

Expand the convolution and inverse together. For one intermediate frequency the difference of the first-order histories vanishes at one endpoint. Integrating by parts twice leaves an inner endpoint term. Its coefficient comes from integrating \(e^{i(c-b)y}\) over \(0\le y\le x\) before dividing by the frequency difference. This is the derivative of the frequency functional, leaving the second integral even at resonance.

CHECKED with \(H=0,J=1\) in one dimension. The exact solution is \(\cosh(\sqrt\epsilon t)\), whose log derivative has second coefficient \(-t^3/3\). The difference term gives \(-t^3/2\), the history integral \(t^3/6\). Differentiating the finite-time transform inserts \(ix\), fixing the sign.

## Limits

Formal at fixed time. No assertion of global invertibility or a uniform large-time series. I did not rederive the microscopic fourth-order matching or run the simulations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED diagnostic only. Eliminating fields from time evolution can produce memory. Kill any prescription that keeps just shifted eigenvalues by the constant-kernel test above. No stationary reduction with a bounded history remainder established.
