---
name: A determinant correction for fixed-boundary rigidity
does: Bounds total squared displacement of a gradient from identity by the distance to rotations with sharp factor 1 + √(n−1).
use_when: The gradient has nonnegative determinant and the trace and determinant averages are fixed.
kind: rigidity
field: Nonlinear elasticity
status: proved
checked: Codex expanded the calibration and checked all scalar minima by hand.
source: https://doi.org/10.5281/zenodo.25648200 Thms 1.1–1.2, Lemmas 2.1–2.2 and §3.3, pp. 2–7.
found: 2026-12-26
---

## Statement

PROVED. Let \(n\ge2\), \(\Omega\subset\mathbb R^n\) nonempty bounded open, \(u-x\in W^{1,n}_0(\Omega;\mathbb R^n)\), and \(\det\nabla u\ge0\) a.e. For the Frobenius norm,
\[
 \int_\Omega|\nabla u-I|^2\le (1+\sqrt{n-1})\int_\Omega{\rm dist}^2(\nabla u,SO(n)).
\]
The factor is optimal even for smooth orientation-preserving diffeomorphisms equal to identity off a compact subset of \(\Omega\).

## Why it works

CHECKED. Put \(q=\sqrt{n-1},\,s=1+1/q\). For singular values \(v_i\) of \(F\) the right integrand including its factor minus the left one equals
\[
 q(\sum(v_i-s)^2-s^2)+2\prod v_i+2[\operatorname{tr}(F-I)-(\det F-1)].
\]
The bracket integrates to zero by approximation with compactly supported perturbations and integration of minors. Minimize the coercive first two terms on the orthant. A zero coordinate pays for the subtraction. At an interior minimum all entries solve \(qt^2-(1+q)t+\prod v_i=0\). A single value must be 1. With \(m\) copies of \(b\) and \(n-m\) of \(a\), use \(a+b=s,\ qab=\prod v_i\) to get \(q[(m-1)a^2+(n-m-1)b^2]\).

## Limits

PROVED in §3, sharpness approaches the flattened spectrum \((s,\ldots,s,0)\) by rank-one splitting and a compensating branch restoring mean identity. I did not replay the localization or Lean proofs. For \(n>2\) the determinant integral is a genuine regularity issue if only quadratic integrability is available. Reflections break the singular-value formula.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for direct substitution. Even flat periodic links can carry nontrivial holonomy. Insert a constant commuting connection before trying to control links by plaquette defects.
- Free-boundary geometric rigidity (2026-12-26) — ARGUED, open. Optimize a comparison rotation and track the boundary minor terms. An affine test already prevents dropping them unchanged.
