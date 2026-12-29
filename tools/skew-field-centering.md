---
name: Exact centering after a binary field tilt
does: Compute the deterministic drift left by a mean-zero field and locate its sharp moment threshold.
use_when: Small skew perturbations are multiplied over many binary sites near a scaling limit.
kind: comparison
field: Random-field Ising models
status: proved
checked: Codex checked the factorization, exponents and one-sided tail integral by hand.
source: https://doi.org/10.5281/zenodo.25646528 §§6–9, pp. 9–13, Theorem 9.1
found: 2026-12-26
---

## Statement

PROVED. Let \(N=L^3,\ \chi_L/N=L^{-p+o(1)},\ 1<p<3/2,\ H_L=\sqrt{N\chi_L}\) and \(\epsilon_L\sqrt{\chi_L}\to\lambda\in(0,\infty)\). For independent copies of centered unit-variance \(g\), put \(h=\epsilon_Lg+d_L,\ m=E\tanh h\). After dividing \(e^{h\sigma}\) by \(\cosh h\), its mean for \(\sigma=\pm1\) is \(e^{b\sigma}/\cosh b,\ b=\operatorname{arctanh}m\). The tilt on the normalized sum \(\sum\sigma/H_L\) is \(H_L b\). A unique offset makes \(m=0\) and tends to zero.

At zero offset let \(\alpha_*=(6-p)/(3-p)\). A finite absolute moment of order above \(\alpha_*\) implies \(H_L b\to0\). For each \(2<\alpha<\alpha_*\) a centered unit-variance law with finite \(\alpha\)-moment gives \(H_L b\to-\infty\). At equality a finite threshold moment and bounded \(H_L\epsilon_L^{\alpha_*}\) suffice for vanishing.

## Why it works

CHECKED. Strict monotonicity with limits \(\pm1\) gives the offset. For \(2<a\le3\), \(|\tanh x-x|\le C|x|^a\). The power of \(L\) in \(H_L\epsilon_L^a\) is \((6-p-a(3-p))/2+o(1)\). At the threshold divide the remainder by \(\epsilon_L^a\) and use dominated convergence. Standardize a Pareto variable of exponent \(\alpha<\beta<\alpha_*\). Its bounded negative tail costs \(O(\epsilon_L^3)\). Substitution on the positive tail gives leading term \(-c\epsilon_L^\beta\int_0^\infty(y-\tanh y)y^{-1-\beta}dy\), finite and strictly negative after the minus sign.

## Limits

This centers the normalized site factors. A quenched scaling limit needs the paper's additional tensor convergence and positivity assumptions. Those inputs and the infinite-volume limit were not checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use for the deterministic Wilson action. A random blocking proposal should check its expected normalized character coefficients before assuming zero drift.
