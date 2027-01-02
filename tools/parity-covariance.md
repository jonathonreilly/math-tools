---
name: Removing the energy covariance with an edge sign
does: Replace a nonlocal connection statistic by a local parity sum up to square-root-volume fluctuations.
use_when: Two replicas give squared expectations and a binary perturbation reveals their common linear response.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED the coefficient and residual algebra by hand, including the distinction between averaged and pointwise conditioning.
source: https://doi.org/10.5281/zenodo.25651779 pp. 1–5, Theorem 1.1, (3.1)–(3.5)
found: 2026-12-26
---

## Statement

PROVED. In a finite free nearest-neighbor box in \(\mathbb Z^3\) at zero field and uniform \(0<J\le J_c\), take two independent Ising currents (weights \(\prod J^{n_e}/n_e!\), even degrees). Let \(Q\) be their sum, \(A_e=(-1)^{Q_e}\), and \(I_e\) indicate connection of the endpoints in the support of \(Q\). For the spin system set \(U_{ab}=\sigma_a\sigma_b,\ g_e=EU_e,\ C_{ef}=\mathrm{Cov}(U_e,U_f)\). Put \(s=\sinh(2J), b=\cosh(2J), h_e=b-sg_e\). For all real weights,
\[
 \mathrm{Var}\sum_e w_e (I_e+g_e A_e/(s h_e))\le C_J\sum_e w_e^2 .
\]
In particular the expected conditional variance of \(\sum w_e I_e\) given all parities has this upper bound. It also has a positive lower bound \(c_J\sum w_e^2\).

## Why it works

PROVED. Reversing the sign of a coupling inserts \(b-sU_f\) in each replica. Switching gives \(E I_e A_f=(g_e h_f-sC_{ef})^2\), \(E A_e A_f=(h_e h_f+s^2 C_{ef})^2\) for distinct edges. For disjoint edges write \(B=(g_eg_f+C_{ef})^2-E I_e I_f\).

CHECKED. In the corrected covariance the linear coefficients in units of \(g_e g_f C_{ef}\) are \(2,-2,-2,2\). The quadratic multiplier is \((1+sg_e/h_e)(1+sg_f/h_f)=b^2/(h_e h_f)\), leaving \(b^2 C_{ef}^2/(h_e h_f)-B\). The paper bounds \(B,C_{ef}^2=O_J(r^{-4})\) by wrong splits and a CITED \(O(1/r)\) spin bound. Absolute row sums converge. For the lower bound select a matching with a fixed fraction of the squared weights, reveal the rest and use isolated edges with two possible states, as in [isolated-pair smoothing](isolated-pair-smoothing.md).

## Limits

The lower bound averages over parities. The constants depend on \(J\), in particular \(h_e\ge e^{-2J}\). This is a variance estimate, with no exponential decay conclusion. The infinite-volume passage and cited infrared estimate were not independently proved.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, worth testing on a **difference** of boxes. Use an exact central insertion as a control variate for the energy derivative, then check whether every extensive coefficient cancels before bounding absolute values. CHECKED failure of a literal reduction to positive center plaquette weights in [the cube test](../work/2026-12-26/b22/transfer.md). An order-volume remainder alone fails.
- Three-dimensional Ising critical energy fluctuations (2026-12-26). ARGUED, open. The parity observable can replace connectivity at any scale dominating the square root of volume. Test the proposed normalization first.
