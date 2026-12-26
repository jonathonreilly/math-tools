---
name: Folding a reciprocal jump into a contracting integral equation
does: Recover a slit-plane function up to scale from a jump involving its value on the opposite ray.
use_when: A three-shift relation and matched zeros give inversion symmetry and subcritical endpoint growth.
kind: bound
field: Integrable probability
status: proved
checked: Codex checked inversion orientation, the operator norm and uniqueness
source: https://hexagonmath.org/2612.08036v1 §4, Reduction to one function through The scaling limit
found: 2026-12-26
---

## Statement

**PROVED** (analytic step, with explicit sufficient regularity). Suppose \(U\ne0\) is analytic on the plane cut along \((-\infty,0]\), with analytic one-sided continuations on the open cut, \(U(1/s)=U(s)\), \(U=O(|s|^{-1/6})\) uniformly at zero and
\[
 U(-t+i0)-U(-t-i0)=-i\sigma r(t)U(t)\quad(t>0),
\]
where \(\sigma=\pm1\), \(r(1/t)=-r(t)\), \(|r|\le1\) on \((0,1)\), \(r\) analytic near the positive ray and analytic and bounded near zero in the slit disk. Then \(U=c+\sigma TU,\ c\ne0\), where
\[
 (Tf)(s)=\frac1{2\pi}\int_0^1r(t)f(t)
  \left(\frac1{t+s}+\frac{s}{1+ts}\right)\,dt,\qquad
 \|T\|_{L^2(0,1)}\le\frac{\pi+\sqrt{\log2-1/2}}{2\pi}<0.58.
\]
Thus \(U/c\) is determined on the interval by a convergent Neumann series and elsewhere by continuation.

## Why it works

**CHECKED** The second kernel is the first at \(1/s\), which reverses the cut sides beyond \(-1\). Antisymmetry of \(r\) corrects the sign. Subtraction removes the jump, \(r(1)=0\) removes the endpoint log, and rotating the short part of the contour away from \(-s\) bounds the integral by \(O(|s|^{-1/6})\). Inversion then leaves only a constant Laurent term. **CITED** Hilbert's integral inequality gives \(\pi\) for the first kernel. **CHECKED** The second squared Hilbert–Schmidt norm is \(\int_0^1s^2/(1+s)\,ds=\log2-1/2\). Contraction excludes \(c=0\).

## Limits

**PROVED** The paper divides an odd trigonometric polynomial lacking frequencies divisible by three by \((\sqrt2\cos(3\theta/2)-1)^{M-1}\sin(3\theta/4)\) before mapping by \(s=e^{3i\theta/2}\). Matching the zeros is essential. The Bessel matching and the external exact loop formula were not independently verified.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No scalar three-shift relation for the Wilson trace is available. No use seen.
