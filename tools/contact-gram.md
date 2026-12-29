---
name: Inverting Gaussian contact probabilities
does: Test exact joint realizability of pair frequencies and recover every two-contact prediction from the same matrix.
use_when: Observations threshold isotropic relative distances at a common radius.
kind: rigidity
field: Probability and polymer geometry
status: proved
checked: CHECKED by Codex by double centering, conditional Gaussian reduction and the boundary derivative sign
source: https://hexagonmath.org/2612.07026v1 §2, Gaussian cooperativity and pair realizability theorems
found: 2026-12-26
---

## Statement

PROVED using CITED Schoenberg geometry. Fix dimension \(d\ge1\) and common radius \(R>0\). Let \(P\) be symmetric with unit diagonal and off-diagonal entries strictly between zero and one. Put \(D_{ii}=0,\ D_{ij}=1/F_d^{-1}(P_{ij})\) off diagonal, where \(F_d\) is the chi-square CDF with \(d\) degrees of freedom. Write \(H=I-\mathbf1\mathbf1^T/n\). There are centered jointly Gaussian \(X_i\in\mathbb R^d\) with covariance \(\Sigma\otimes I_d\) and \(\Pr(|X_i-X_j|\le R)=P_{ij}\) exactly when \(G=-HDH/2\succeq0\). One choice is \(\Sigma=R^2 G\).

For two incident contacts \(ij,jk\) put \(a=D_{ij}^{-1/2}, b=D_{jk}^{-1/2}\) and \(\rho=(D_{ij}+D_{jk}-D_{ik})/(2\sqrt{D_{ij}D_{jk}})\). Their joint probability is
\[
\int_0^{a^2} F_{d,\rho^2 t/(1-\rho^2)}(b^2/(1-\rho^2))\,dF_d(t)
\]
for \(|\rho|<1\), using the noncentral chi-square CDF indexed by noncentrality. At \(|\rho|=1\) it is the smaller marginal. For fixed \(a,b\) it increases strictly in \(|\rho|\).

## Why it works

CHECKED. Each \(D\) entry is the coordinate variance of the difference divided by \(R^2\). Double centering removes the two diagonal terms. Conversely evaluating \(G\) on \(e_i-e_j\) recovers \(D_{ij}\). Condition the second standardized difference on the first. For monotonicity, the derivative of the joint Gaussian density in \(\rho\) is the sum of mixed coordinate derivatives (Fourier transform). Two integrations by parts on the balls give the integral of the density times the dot product of the two unit normals. Pair opposite directions. For positive correlation the density is larger at positive dot product, strictly on a set of positive surface measure.

## Limits

ARGUED. The Gram rank is a number of latent Gaussian factors and need not be at most \(d\). Edge-specific unknown thresholds or arbitrary noncentral means invalidate this inversion. I did not check the empirical inference.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No gap use. An isotropic Gaussian fit could test an approximation but provides neither compact-group transport nor decay.
