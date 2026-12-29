---
name: Reading acoustic dispersion from density transport
does: Compute the fourth-order acoustic coefficient from the stationary profile and its density derivative.
use_when: A simple phase zero mode couples to a positive transverse operator whose excited spectrum is expensive to compute.
kind: comparison
field: Bose gases and spectral theory
status: proved
checked: Codex checked the pole expansion and flux factors by hand
source: https://hexagonmath.org/pdf/2612.08011v1 §§1–2, Theorems 1.4 and 2.2, pp. 4–6
found: 2026-12-26
---

## Statement

PROVED. On the line let \(V\) be continuous, even and confining (\(V\to+\infty\)). For \(g>0\) let \(\phi\) be the positive real unit \(L^2\) minimizer of \(\langle f,Hf\rangle+g\int f^4/2,\ H=-\partial_z^2/2+V\). Set \(\rho=\phi^2,\ N(z)=\int_{-\infty}^z\rho,\ H_0=H+g\rho-\mu,\ H_2=H_0+2g\rho\), with \(H_0\phi=0\). Write dots for \(g\partial_g,\ c^2=\dot\mu\). With \(\epsilon=q^2/2>0\), the bottom of the form product \((H_0+\epsilon)^{1/2}(H_2+\epsilon)(H_0+\epsilon)^{1/2}\) is
\[
c^2q^2+q^4\left(\tfrac14+\tfrac14\int\dot\rho^2/\rho-c^2\int\dot N^2/\rho\right)+O(q^6).
\]

## Why it works

CITED ground-state uniqueness and analytic perturbation. PROVED. Differentiate the equation to get \(H_2(\dot\phi+\phi/2)=c^2\phi\). Peel the phase pole off the inverse and move its square roots to the positive factor. With \(P=|\phi\rangle\langle\phi|,\ B=(H_2+\epsilon)^{-1}\), let \(\tau\) be the top eigenvalue of \(B^{1/2}(P+\epsilon R_\epsilon)B^{1/2}\), \(R_\epsilon\) the reduced resolvent of \(H_0+\epsilon\). The desired bottom is \(\epsilon/\tau\).

CHECKED. Rank one gives \(\tau_0=\langle\phi,\chi\rangle=1/(2c^2)\), \(\chi=H_2^{-1}\phi\). Differentiating the rank-one eigenvalue and adding the reduced term yields \(\tau'_0=-\|\chi\|^2+\langle\chi,R_0\chi\rangle/\tau_0\). The \(q^4\) coefficient is \(-\tau'_0/(4\tau_0^2)\). For \(u=\dot\phi\), writing the test as \(\phi h\) turns the variational formula for \(\langle u,R_0u\rangle\) into the supremum of \(-\int\dot N h'-\int\rho(h')^2/2\). Completing the square with truncated derivatives gives \(\int\dot N^2/(2\rho)\).

## Limits

A simple isolated zero and positivity of \(H_2\) are essential. The single antiderivative uses one dimension. The harmonic-trap root, interval bounds and global minimum in later sections were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. The reduced resolvent already needs control of the spectrum above the ground state. Inserting the Wilson transfer operator would risk assuming the desired uniform bound.
