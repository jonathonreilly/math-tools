---
name: Block marginal subtraction in narrow Fourier cones
does: Turn exact marginal agreement and directional decay into an integrable kernel of small norm.
use_when: A nearly singular family of averaging maps remains well conditioned on individual coordinate blocks.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for the anisotropic rescaling, summable exponent and forest count
source: https://hexagonmath.org/2612.08345v1 · §4, block-axis cancellation and wider-sector induction
found: 2026-12-26
---

## Statement

PROVED (multiplier step). Partition d coordinates into at least two nonempty blocks. For a probability μ on $\mathbb R^d$ let $\pi$ be the product of its block marginals and $\Delta=\widehat\mu-\widehat\pi$. Suppose in the cones $|\zeta_{S^c}|\le2\kappa|\zeta_S|$ each derivative through order $d+2$ is bounded by $C_N(1+\epsilon|\zeta|)^{-N}$ for arbitrarily large N, uniformly for $0<\epsilon<1/2$, $\kappa=\epsilon^{d+4}$. For smooth cutoffs χ equal to one on the unit ball and zero outside radius two, the multiplier
$$\Delta(\zeta)\sum_S \chi(\zeta_{S^c}/(\kappa|\zeta_S|))$$
has inverse Fourier transform of $L^1$ norm $O(\epsilon^2)$, also after any common invertible linear frequency change. Constants depend on d, cutoffs and decay bounds.

## Why it works

CHECKED. On a dyadic annulus $|\zeta_S|\asymp h$ write $\zeta=(hu,\kappa h v)$. Since $\Delta(hu,0)=0$, integrate the transverse derivative. On a fixed compact support all rescaled derivatives up to $l=d+1$ cost $O_N(\kappa h(1+h)^l(1+\epsilon h)^{-N})$. Integration by parts gives the same kernel norm bound. Summing costs $O(\kappa\epsilon^{-l-1})=O(\epsilon^2)$. Linear rescaling cancels in the integral. For the wider sectors the paper uses dyadic lengths. On any fixed graph, log-ratios on a spanning forest determine the others by path addition, so only d−1 independently varying labels need be counted.

## Limits

Marginal agreement alone does not imply the directional decay. The argument controls a fixed multiplier. A supremum over witnesses needs the paper's further depth induction, which I did not verify in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worth testing as an error estimate for a joint law of a fixed number of smeared boundary modes. Compare the product of the true marginals with the joint law before taking norms. Reject if cone constants grow with the cutoff or a wide sector retains unsuppressed mass. Untested. Cancellation alone also occurs for U(1).
