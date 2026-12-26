---
name: One spare level for constrained interpolation
does: Realize arbitrary conditional expectations when attainable diagonals obey one linear constraint.
use_when: Geometrically decaying occupation probabilities permit a correction on the highest level.
kind: algebraic
field: Quantum Hamiltonian simulation
status: proved
checked: Reader checked the constraint, Vandermonde limit and coefficient cost. No simulation error estimate checked.
source: https://arxiv.org/pdf/2612.40049v1 §5.2–5.3, equations (73)–(85), pp. 19–21
found: 2026-12-26
---

## Statement

PROVED for the mediator. CHECKED general form. Fix D distinct nonnegative numbers θ_j, levels r=0,…,D, positive C_r with C₀=1, and a constraint \(\ell\cdot d=0\) with \(\ell_D\ne0\). In experiment j sample r with probabilities proportional to \((\eta\theta_j)^r/C_r\), taking 0⁰=1. For all sufficiently small η>0, every table g∈ℝᴰ is realized by exactly one allowed d with \(E_j d_r=g_j\). For r<D, \(|d_r|\le C\eta^{-r}\|g\|_\infty\), and the top entry costs at most \(C\eta^{1-D}\|g\|_\infty\), with C depending on fixed interpolation data.

## Why it works

CHECKED. Use columns \(C_r\eta^{-r}(e_r-\ell_r e_D/\ell_D)\) for r<D. The matrix of expectations tends to \((\theta_j^r)\) since the correction carries an extra \(\eta^{D-r}\). Its inverse stays bounded. The last coefficient is fixed by the constraint. In the paper the linear functional evaluates a generating polynomial at −1. Repetition of unit weight forces a root there in every attainable column.

## Limits

Colliding interpolation points or a vanishing last constraint coefficient break the proof. Small η can demand very large signed fields.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A last-representation correction that becomes huge with the cutoff cannot provide a uniform trace comparison.
