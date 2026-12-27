---
name: Momentum cancellation by distant score products
does: A positive slow band for the infinite-volume Gibbs sampler forces slow modes at every sufficiently small nonzero finite-box momentum.
use_when: A putative gap estimate tests only a few near-zero Fourier modes and the limit may mix phases.
kind: rigidity
field: Interacting particle systems
status: proved
checked: CHECKED the interval endpoints, locality argument and center invariance against the manuscript.
source: https://doi.org/10.5281/zenodo.25552333 Theorem 1, Lemmas 4–8, Prop. 9, Corollaries 2 and 10.
found: 2026-12-24
---

## Statement

**PROVED.** In dimension $`d\ge2`$ take periodic Wilson measures with all side lengths tending to infinity at fixed finite $`\beta\ge0`$, compact metrizable group and finite-dimensional unitary representation. Suppose they converge weakly to $`\mu`$. For $`H=\sum_e(1-E_e)`$ with each link conditionally redrawn at rate one, if the spectral projection on $`(0,\lambda/2)`$ is nonzero on the closed span of invariant local functions, then for some $`\delta>0`$, all sufficiently late boxes at every grid momentum $`0<|k|<\delta`$ have nonzero spectral projection on $`(0,\lambda)`$ on gauge-invariant, center-neutral functions.

## Why it works

**PROVED.** Approximate a slow band by a local score $`Hq(H)g`$. Conditional centering cuts off its covariance and energy symbols in displacement. Choose a packet and a distant conjugate to bring the momentum to zero. The form costs two packets. A third, farther local average selects favorable invariant components. Two-sided centering bounds the displacement support independently of that last separation. Strict slack persists near zero by uniform convergence of finite Fourier sums.

## Limits

**CHECKED.** The conclusion excludes zero momentum. Its contrapositive gives an infinite-volume gap above the kernel. The kernel may contain phase indicators, so the result alone cannot provide a unique vacuum or a centered Poincaré inequality.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Use a lowest nonzero temporal frequency to falsify a proposed global gap. A nontrivial tail invalidates the shortcut to centered coercivity. Open in the intended component.
