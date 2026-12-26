---
name: Rounding local vector estimates on support components
does: Replace question-dependent vectors by a shared reference in each connected component with a weighted squared error bound.
use_when: Two observers agree approximately on a vector through their shared endpoint labels, even when joint support has holes.
kind: local-to-global
field: Quantum information
status: proved
checked: Codex checked path congestion, normalization and a mean-vector variant by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Threshold-parallel-repetition-for-finite-dimensional-entangled-games-September-25-2026/paper.pdf §5, the component conditioning proposition
found: 2026-12-22
---

## Statement

**PROVED.** For a finite joint distribution \(\mu(x,y)\), join positive pairs sharing either coordinate. Write \(H_j\) for components, \(\lambda_j\) for their masses, \(\mu_j\) for conditional laws and \(\kappa=8\max_j\big((|H_j|-1)/\min_{z\in H_j}\mu_j(z)\big)\). Fix one root \(r_j\) per component. Given vectors \(v_{xy},a_x,b_y\) in one Hilbert space and \(c_{xy}=\|v_{xy}-a_x\|^2+\|v_{xy}-b_y\|^2\),
\[
 \mathbb E_\mu\|v_z-v_{r_{j(z)}}\|^2\le(\kappa/2)\mathbb E_\mu c_z .
\]
This remains true under an extra nonnegative weighted sum over families with weights independent of \(z\).

**PROVED** application. For finite two-player one-round Boolean games of entangled value \(v<1\), independent draws from \(\mu\), finite-dimensional joint strategies and \(d\) the product of answer alphabet sizes, the conditioning mean of [tested-tail](tested-tail.md) is at most \(v+\sqrt{\log(1/p_C)/(2m)}+4\sqrt{\kappa\tau_C}+2\kappa\tau_C\), \(m=k-|C|\). Take \(T=\delta^2/(1024(1+\kappa))\) there.

## Why it works

**CHECKED.** Adjacent vectors use a common anchor, so their squared distance costs at most twice the sum of the two errors. On a simple root path use Cauchy–Schwarz and count each vertex at most twice. Pass to the weighted mean by dividing by the minimum conditional mass. If the original weighted squared norm is \(p\) and replacement costs \(E\), any positive contraction's quadratic form changes in weighted sum by at most \(2\sqrt{pE}+E\), also for the identity. Pay twice to compare success and mass. In the game \(E\le\kappa p\tau_C\) by [effect purification](effect-purification.md). Each player knows the component. The shift of component frequencies costs the remaining term by relative entropy and Pinsker's inequality.

**CHECKED** variant. If only a common vector is required, replace the root by the component mean. Let \(P_x,P_y\) be conditional expectations onto the individual coordinates in \(L^2(\mu)\). If \(I-(P_x+P_y)/2\) has lower bound \(\lambda>0\) off component constants, then mean replacement costs at most \(\mathbb E c_z/(2\lambda)\). Indeed the two squared residuals to the optimal anchors sum to twice the Dirichlet form. Apply coordinatewise. This variant is a hand deduction, not an attribution to the paper.

## Limits

**ARGUED.** A tiny support mass may ruin the root bound. A tiny spectral gap may still ruin the mean bound. A normalized comparison cannot drop the cost of changing the norm. The manuscript's external universal conditioning theorem was not checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Before taking a worst path through link data, test the two conditional expectations of overlapping blocks on a gauge-invariant slow mode. If its residual vanishes compared with its variance, no uniform mean replacement is available. This concerns the auxiliary block law only.
- **ARGUED · Distribution-independent parallel repetition rates (2026-12-22), open.** Compare the mean bound with the root bound on a nearly disconnected support.
