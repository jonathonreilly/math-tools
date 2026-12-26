---
name: Variance retained by a line fit to an orbital arc
does: Predicts how much of a random circular displacement survives subtraction of position and velocity.
use_when: A long-period signal is inadvertently removed by fitting nuisance drift.
kind: bound
field: Astrometry
status: proved
checked: Codex · Recomputed the orthogonal projections and long-period constant. No catalogue, prior or injection recovery audit.
source: https://arxiv.org/abs/2612.39784 Appendix A equations (A1)–(A3), pp. 16–17 and §§4.1–4.2 for the empirical procedure
found: 2026-12-26
---

## Statement

**PROVED** in the idealized circular model. Use uniform time measure on $[-T/2,T/2]$, $T>0$, a circular displacement of radius $a_0$ and period $P>0$ with isotropically random orientation and phase, seen along one unit direction. After least-squares removal of a constant and a slope, the expected mean-square residual is
\[
 \frac{a_0^2}3\left[1-\left(\frac{\sin z}z\right)^2
 -3\left(\frac{\cos z}z-\frac{\sin z}{z^2}\right)^2\right],\qquad z=\pi T/P .
\]
The root of this expectation is asymptotic to $a_0 z^2/(3\sqrt{15})$ as $z\to0$. If $a_0\propto P^{2/3}$ the retained amplitude decays like $P^{-4/3}$ for fixed $T$.

## Why it works

**CHECKED.** Set $u=2t/T$. The two random sine and cosine coefficients have variance $a_0^2/3$ and zero covariance. Project $e^{izu}$ on the orthonormal pair $1,\sqrt3u$ in uniform probability measure. The coefficients are sinc and $-i\sqrt3$ times its derivative. At small $z$ the surviving leading term is $-z^2(u^2-1/3)/2$, with squared norm $z^4/45$.

## Limits

The paper uses the curve to interpret wide-orbit selection. Discrete cadence, changing scan angles and fitted annual parallax require the actual weighted residual projection. The empirical selection threshold was calibrated by simulation and has exceptions (§5.1).

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct bound.** Fitting smooth backgrounds to correlators can hide very slow modes. Project a low-energy exponential using the actual fit before interpreting a null residual. The orbital averaging law itself is inapplicable.
