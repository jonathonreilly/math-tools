---
name: Sharp invisibility depth for quadratic observables
does: Construct equal-energy singlets with identical low-order stress data and a provably nonzero first separating correlation.
use_when: A low-degree observable algebra is being used to identify a state or a spectral sector.
kind: counterexample
field: Free quantum fields
status: proved
checked: Codex checked the occupation distance, quadrature cancellation, Gaussian combinatorics and separation argument. Free curl spectrum and operator domains are imported.
source: https://doi.org/10.5281/zenodo.25643473 §§2–4, Theorem 1 and Lemma 1, pp. 2–5
found: 2026-12-28
---

## Statement

**PROVED.** Use the free transverse Maxwell field on the ultrastatic cylinder with round sphere $S^3_R$, $R>0$, and a common Wick prescription. In real orthonormal positive curl shells $j$ with frequencies $j/R$ and multiplicities $j^2-1$ let $P_j^\dagger=\tfrac12\sum_\alpha(a^\dagger_{j\alpha})^2$. For $\ell\ge2$, $m=\ell+1$, $h=\ell+2$, integers $r\ge1$, normalize the two vectors
$$A\propto(P_\ell^\dagger P_h^\dagger)^r|0\rangle,\qquad
B\propto(P_m^\dagger)^{2r}|0\rangle.$$
The orthogonal states $(A\pm B)/\sqrt2$ are stationary rotation singlets of equal excitation energy $4r\hbar m/R$. Every defined word of fewer than $4r$ smeared stress tensors has identical expectations. Some product of $4r$ energy densities smeared with nonnegative smooth functions of pairwise spacelike separated support distinguishes them, also after taking connected parts.

## Why it works

**CHECKED.** Only cross matrix elements matter. Going from $(0,4r,0)$ to $(2r,0,2r)$ costs $8r$ ladder operations. At equality there is no room for a contraction. For equal helicity the electric and magnetic pair terms cancel by $i^2+1=0$. Only $2r$ transfers from the middle to each outside shell survive.

**PROVED / CHECKED.** At one formal spacetime point let $E_j$ evaluate shell modes in the tangent frame. Isotropy and integration give $E_j E_j^T=(j^2-1)I/(3\operatorname{Vol})$. Transfer matrices $W_j$ are positive multiples of $E_j^TE_m$. For a standard real Gaussian $Z$ in the middle shell, $(P_m^\dagger)^{2r}|0\rangle$ equals $(2r)!/(4r)!$ times $\mathbb E(Z\cdot a^\dagger)^{4r}|0\rangle$ by Gaussian moments. The pair bras pick a positive multiple of $\mathbb E[\|W_\ell Z\|^{2r}\|W_h Z\|^{2r}]>0$. The saturated cross kernel is a finite smooth sum. Separate its arguments slightly at equal time and then smear, retaining positive real part. All proper cumulant subtraction terms cancel.

## Limits

**CHECKED.** The common point is evaluated only in the smooth cross kernel. There is no coincident product assertion. Increasing depth also raises the energy. This does not exhibit a state invisible at all orders.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), worked as a warning.** Before inferring completeness from a bounded number of stress insertions, test states with distant occupations and the same symmetry labels. This example defeats that inference in a free theory. It cannot disprove density of all local words in an interacting vacuum sector.
