---
name: Dual spectral envelopes with uncertain correlators
does: Bound a spectral integral from noisy linear data and propagate an endpoint sign over a continuous time interval.
use_when: A finite table of positive-measure moments has deterministic error bounds and a sign must hold between sample times.
kind: bound
field: Lattice spectroscopy and inverse problems
status: conditional
checked: CHECKED by Codex by integrating the two inequalities and checking the uniform tail reduction
source: https://doi.org/10.5281/zenodo.25655908 §4.2 pp. 11–12, previous source https://arxiv.org/abs/2612.04614 §§II.1–II.3
found: 2026-12-26
---

## Statement

CHECKED general form, extending the existing entry of this name. Let ν≥0 be a measure, f,K_i integrable, and m=∫K dν in c+B{u:‖u‖₂≤1}. A pointwise majorant f≤aᵀK implies ∫f dν≤aᵀc+‖Bᵀa‖₂. For a minorant reverse the inequality and subtract the norm. For |m_i−Y_i|≤E_i replace the centre by Y and the error by Σ|a_i|E_i.

PROVED method in §4.2, stated with free constants. For ν on [0,∞), let K_i(x)=cosh(a_i x) with a₀=0 and some a_j>0. Assume all rows finite with the box errors above. Set C(t)=∫cos(tx)dν. Choose b>0, κ≥0, D>0, η≥0 and coefficients w with
\[
\cos(bx)+\eta\ge\sum_i w_i K_i(x),\qquad
 w\cdot Y-\sum_i |w_i|E_i>\eta(Y_0+E_0).
\]
Suppose also that for all x≥0 and 0<t≤b
\[
 x^2\,\mathrm{sinc}(tx)+\kappa\cos(tx)\ge(\kappa-1+D)-D K_j(x),
\quad
(\kappa-1+D)(Y_0-E_0)>D(Y_j+E_j),\quad \kappa-1+D\ge0.
\]
Here sinc(y)=sin(y)/y with value one at zero. Then every compatible C is positive on [0,b].

## Why it works

CHECKED. Integrate the first inequality for C(b)>0. The second gives −C′(t)/t+κC(t)>0, so exp(−κt²/2)C(t) decreases. The exponential row justifies differentiation. For x≤3/b both sinc(tx) and cos(tx) decrease up to b. Above the split use sinc≥−1/4 and cos≥−1. Indeed up to π the sine is nonnegative, between π and 4 use sin y≥−(y−π), and thereafter use −1. This reduces the continuum of times to two scalar tests in x. Fit a trial minorant by matching values and derivatives at contact nodes. Certify the entire compact interval and bound the far tail by the largest exponential. For lattice exponentials a change of variable z=exp(−E) may instead turn the check into polynomial positivity on [0,1].

## Limits

A confidence region is an assumption. Checking a frequency grid alone gives no pointwise certificate. A feasible opposite-sign spectrum gives an upper witness for the earliest possible zero, and says nothing about every spectrum crossing. The source's numerical enclosures were not replayed. The original uncertain-correlator application was numerical.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Audit any finite list of Euclidean rows used to exclude low-energy support. A single probe may miss states, and an arbitrarily small new atom need not violate those rows. First test positive slack on an interior interval by the correction below. This is a falsifier, not a proof of a gap.
- CHECKED §1.2. If a feasible density is bounded below by c>0 on a compact interval I away from the proposed atom and continuous row kernels remain independent there, form G=∫_I KKᵀ dx. Adding mass ε at x₀ and subtracting the density ε 1_I KᵀG^{-1}K(x₀) preserves all rows, and positivity survives for small ε. This fails for a boundary table forcing discrete support or for additional realization constraints. In particular a unit-multiplicity trace relative to a known ground state is different from a weighted probe.
