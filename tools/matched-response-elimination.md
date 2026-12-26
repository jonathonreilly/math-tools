---
name: Eliminating a common finite response across regulators
does: Recover a fourth-order logarithmic coefficient from a first-order slope under matched effective expansions.
use_when: Two discretizations couple to the same subtracted operator with widely different powers of the spacing.
kind: comparison
field: Lattice field theory
status: conditional
checked: Codex by hand, elimination and sensitivity with the continuum intercept held fixed
source: https://arxiv.org/pdf/2612.40704v1, §§III–V, eqs. (10)–(12), (18)–(22), App. B4 eq. (B37) and App. C
found: 2026-12-26
---

## Statement

ARGUED by matching, tested by fits. In the infinite-chain Schwinger model at θ=π put z=ga and c₀>0 the common critical mass in units of g at z=0. Let b be the staggered critical ratio's coefficient of z⁴ log z after separating its double log. Let K be the coefficient of z for Wilson parameter 1 after adding the mass shift defined by zero central electric field at reference angle π/2. Perturb the staggered Hamiltonian by κ/(4a) times the sum of adjacent products of occupations centered at ½. Define B as the limit of the derivative at κ=0 of the critical mass ratio minus c₀ log(z)/(2π), differentiating first.

Assume the limit exists and the two matching equations hold, with L=log(4√π)/(4π),
$$b=-17c_0/(768\pi^2)-3c_0^3/(64\pi)-3B/(16\pi),\qquad K=c_0^2/4+B/(2c_0)+L.$$
Then
$$b=-17c_0/(768\pi^2)+3c_0^3/(64\pi)-3c_0(K-L)/(8\pi).$$

## Why it works

CHECKED. Substitution of B=2c₀(K−L−c₀²/4) changes the sign of the net cubic. At fixed c₀ a slope error δK costs 3c₀|δK|/(8π). The leading response to B is order z in one experiment and z⁴ log z in the other. ARGUED. Matching requires both mass and velocity corrections. The −½ in (B37) survives the logarithm subtraction.

## Limits

Perturbative locality, analyticity of subtracted coefficients and the common operator normalization are assumptions here. A biased intercept pollutes a slope by order δc₀/z. Shared inputs need covariance propagation. I did not derive the matching or replay the fits.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. First establish an identical normalized irrelevant insertion for two Wilson families on both tori. A free finite counterterm or an error multiplied by D⁴ kills transport at the required accuracy. Two-dimensional abelian data give no nonabelian estimate.
