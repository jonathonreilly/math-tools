---
name: Exact elliptic mode repair at regular zeros
does: Turns a regular quasimode into a simple eigenfunction by changing a conductivity and a density.
use_when: Division by a sign-changing approximate eigenfunction is singular at the nodal set.
kind: construction
field: Spectral geometry
status: proved
checked: Codex expanded the divergence correction and checked simplicity using the negative index
source: https://arxiv.org/pdf/2612.37358 Lemma 6.3 p. 28 equations (6.25)–(6.29)
found: 2026-12-29
---

## Statement

PROVED · algebraic step. On a smooth connected closed Riemannian manifold let \(a,\rho>0\) be smooth and \(u\) smooth real, with \(u^2+|\nabla u|^2>0\) everywhere. Fix \(k>0\). Define
\[
R=\operatorname{div}(a\nabla u)+k^2\rho u,\quad F=R/(u^2+|\nabla u|^2),\quad
a_0=a-uF,\quad \rho_0=\rho+k^{-2}(\operatorname{div}(F\nabla u)-uF).
\]
If both outputs are positive, \(u\) is an exact mode of \(-\rho_0^{-1}\operatorname{div}(a_0\nabla)\) at \(k^2\). Its eigenvalue can be made simple while preserving \(u\) by an arbitrarily small smooth perturbation in any ball on which \(u\ne0\).

## Why it works

CHECKED. Expanding the new residual cancels the two divergence terms and leaves \(R-F(|\nabla u|^2+u^2)=0\). For a nonzero smooth nonnegative bump \(\chi\) compactly supported in the ball add \(t\chi\) to \(a_0\) and \(-t\operatorname{div}(\chi\nabla u)/(k^2u)\) to \(\rho_0\), extended by zero. Integration by parts changes the shifted quadratic form at \(v\) by \(t\int\chi u^2|\nabla(v/u)|^2\). For small \(t>0\) the old negative subspace stays negative. On its complement the new form is nonnegative, with equality only on multiples of \(u\) by unique continuation (CITED). The min–max principle gives simplicity.

## Limits

ARGUED. Regular zeros protect the denominator. Positivity and smallness in a chosen norm require estimates on normalized residual derivatives. I did not verify the preceding quasimode construction or its realization by one metric.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. This changes the operator to fit an observable. The Wilson family fixes its operator independently.
- ARGUED · Inverse nodal geometry (2026-12-29). Check positivity after correction first when prescribing a regular nodal hypersurface.
