---
name: Separating conformal and harmonic widths by a warped metric
does: Construct a complete conformal plane admitting a harmonic diffeomorphism from the disk.
use_when: Two length tests agree for large warp factors but differ sharply near zero.
kind: counterexample
field: Geometric analysis
status: proved
checked: I checked the metric completeness, period bounds and tension equations.
source: https://arxiv.org/pdf/2612.35853v1 §2, pp. 3–5, lemma and equations (1)–(4)
found: 2026-12-26
---

## Statement

**PROVED.** For positive even smooth \(f:\mathbb R\to(0,\infty)\) with
\[
 \int_0^\infty f^{-1}dr=\infty,\qquad a=\int_0^\infty(1+f^2)^{-1/2}dr<\infty,
\]
the metric \(dr^2+f(r)^2dt^2\) on \(\mathbb R^2\) is complete and conformally the plane. It receives a harmonic diffeomorphism from the unit disk. One real analytic choice is \(f(r)=\cosh r+\sinh r\sin r\).

## Why it works

**CHECKED.** Finite length bounds \(r\), hence bounds \(t\) using the positive minimum of \(f\) there. Integrating \(1/f\) gives the global conformal coordinate. Invert \(u(r)=\int_0^r(1+f^2)^{-1/2}\) to get \(\rho\). The map \((x,y)\mapsto(\rho(x),y)\) from \(|x|<a\) has orthogonal coordinate gradients and \(\rho''=f(\rho)f'(\rho)\), the two harmonic map equations. Precompose with \(4a\arctan(w)/\pi\).

Set \(p=(1+\sin r)/2\). Then \(f=e^rp+e^{-r}(1-p)\). On a period the integral of \(1/[Ap+B(1-p)]\) is \(2\pi/\sqrt{AB}\) by the half-angle substitution for \(A,B>0\). On period \(n\ge0\), beginning at \(2\pi n\), bound the two coefficients above by \(e^{2\pi(n+1)},e^{-2\pi n}\). The reciprocal integral is at least \(2\pi e^{-\pi}\). Meanwhile \(1/\sqrt{1+f^2}\le\sqrt 2/(1+e^{2\pi n}p)\) gives a summable upper bound \(2\pi\sqrt2/\sqrt{1+e^{2\pi n}}\).

## Limits

**CHECKED.** A uniform positive lower bound on \(f\) would make the two integrands comparable. The target is a specific nonflat metric. Conformal equivalence of targets does not preserve harmonicity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. This is a warning about replacing reciprocal weights by truncated ones when testing rare thin regions. One period already gives the obstruction.
