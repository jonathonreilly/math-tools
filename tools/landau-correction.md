---
name: Lowest Landau level correction after a Mehler solve
does: Repair the magnetic resolvent on selected angular modes by one-dimensional solves on an already smoothed input.
use_when: The cheap separable operator overestimates the energy of a degenerate band by a mode-dependent shift.
kind: comparison
field: Spectral methods in quantum chemistry
status: proved
checked: Codex checked the multiplier identity and derived the omitted-mode norm.
source: https://arxiv.org/pdf/2612.41066v1 §§2.2 and 3.3, pp. 9–10, (3.12)–(3.13)
found: 2026-12-26
---

## Statement

PROVED (identity). On $L^2(\mathbb R^3)$ write $z=x_3$, $\rho^2=x_1^2+x_2^2$, $\omega=B/2>0$, $H_d=(-\Delta+\omega^2\rho^2)/2$, $H=H_d+\omega L_3$ with $L_3=-i(x_1\partial_2-x_2\partial_1)$. For $c>0$, $f\in L^2$ solve $u=(H_d+c)^{-1}f$. Use normalized transverse functions $\chi_m=(\omega^{m+1}/(\pi m!))^{1/2}(x_1-i x_2)^m e^{-\omega\rho^2/2}$ and $u_m(z)=\langle\chi_m,u(\cdot,z)\rangle$. For integer $M\ge0$ put
\[
P_M f=u+\sum_{m=1}^M\omega m\,\chi_m(-\partial_z^2/2+c+\omega)^{-1}u_m .
\]
This equals $(H+c)^{-1}$ on the retained modes $0\le m\le M$ tensored with arbitrary longitudinal data, and $(H_d+c)^{-1}$ on their orthogonal complement.

## Why it works

CHECKED. The transverse eigenvalues are $(m+1)\omega$ and $\omega$ because $L_3\chi_m=-m\chi_m$. In longitudinal frequency put $A=c+\omega+\xi^2/2$. The repaired multiplier is $(1+\omega m/A)/(A+\omega m)=1/A$. All solves after the common smoothing use the same kernel $e^{-\sqrt{2(c+\omega)}|z|}/\sqrt{2(c+\omega)}$. The original Mehler solve separates by writing the transverse quadratic as a difference square plus $(\cosh(\omega t)-1)(\rho_x^2+\rho_y^2)$.

## Limits

CHECKED. Even restricted to the lowest band the error norm for any finite $M$ is $1/(c+\omega)$, by letting $m\to\infty$ and localizing near $\xi=0$. Strong convergence on that band follows by a square-summable tail. The higher bands remain approximate. ARGUED. The optimization results are numerical, with no convergence guarantee. No quadrature or atom calculation was replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, failed as a uniform truncation argument. A transfer preconditioner could correct a selected sector exactly. First take the supremum over omitted modes. Even here the omitted low band defeats norm convergence, and no complementary estimate is available for Wilson data.
