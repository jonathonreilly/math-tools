---
name: Carry a local collision cost through periodic approximation
does: Protects a fixed-cutoff estimate against energy released when the singularity is restored.
use_when: A boundary repair preserves divergence but may alter rare pairs or fail to be a gradient.
kind: multiscale
field: Renormalized energy
status: proved
checked: CHECKED by Codex · the two-cutoff sign, background integral, projection and limit ordering. The screening estimates are imported from the paper here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf Appendix B, stationary minimizers, screening and reflection, and §8, energy definitions
found: 2026-12-22
---

## Statement

**PROVED.** The reusable final step is as follows. Use unit planar background and simple point charges. For $s=0$ work in the plane with $w=1,\ g=-\log|X|,\ \kappa=2\pi$. For $0<s<2$ embed the plane at $y=0$ in three dimensions with $w=|y|^{s-1},\ g=|X|^{-s},\ \kappa=4\pi$. Fields satisfy $-\operatorname{div}(wE)=\kappa(\sum_p\delta_p-\text{plane area})$. For $f_\eta=(g-g(\eta))_+$ remove $\sum_p\nabla f_\eta(X-p)$ from $E$ to obtain $E_\eta$. Write $\sigma_{p,\eta}=(-g'(\eta)/\kappa)w\,dS$ on the sphere about $p$ of radius $\eta$. Put
$$q_\eta(p-q)=f_\eta(p-q)+\int f_\eta(X-p)\,d\sigma_{q,\eta}(X),\qquad
F_\eta=\int_{\mathbb R^2}f_\eta(x,0)\,dx.$$
For a periodic cell of area $A$ with $A$ charges, let $W_\eta$ be the integral of $w|E_\eta|^2$ over the full cell cylinder divided by $A$, minus $\kappa g(\eta)$. For the canonical periodic gradient with finite truncated energy the untruncated renormalized value $V=\lim_{\rho\downarrow0}W_\rho$ satisfies
$$V=W_\eta+\frac{\kappa}{A}\sum_{p\ \mathrm{in\ cell}}\sum_{q\ne p}q_\eta(p-q)-2\kappa F_\eta.$$
Include all images, omitting just the identical particle.

Consequently suppose a sequence $\eta\downarrow0$ admits square repairs with exactly one charge per unit area on average, zero outer normal flux, finite truncated energy, $W_\eta\le m+2\kappa F_\eta+\epsilon_\eta$ using square averages, and ordered defect per area at most $d_\eta$ including $\kappa$. Require every charge more than $\eta$ from the edge and $\epsilon_\eta,d_\eta\to0$. Reflection and canonical projection give periodic gradients with $V\le m+\epsilon_\eta+d_\eta$.

## Why it works

**CHECKED.** In the periodic cell expand the difference of squared fields at $\rho<\eta$ as a product of their sum and difference. The latter is $\nabla\sum_p(f_\eta-f_\rho)(X-p)$. Integration by parts pairs this with the two smeared sources minus twice the background. The self term $\kappa(g(\rho)-g(\eta))$ per charge cancels the subtraction. Distinct pairs give $q_\eta$ in the limit. Polar integration gives $F_\eta=\pi\eta^2/2$ or $\pi s\eta^{2-s}/(2-s)$ respectively. Since $q_\eta\ge0$ vanishes for distances at least $2\eta$, reflection adds no cost per area. The difference of periodic fields with equal sources is weighted divergence free and unchanged by truncation. Orthogonality to the canonical truncated gradient, with vanishing vertical boundary term, gives the energy decrease.

**PROVED.** The paper gets $d_\eta$ from a stationary minimizing law. If its mean cutoff energy is $a_\eta\to m$, Fatou on the two-cutoff pair term bounds expected defect by $m-a_\eta+2\kappa F_\eta$. Coincidences would cost $\kappa(g(\rho)-g(\eta))$ apiece and are ruled out before appealing to minimality for simple configurations. Choose a realization of small defect for each cutoff, then the shell fraction, then the large box. New points are placed in cells with clearance, so every close pair was already present.

## Limits

**ARGUED.** This isolates how to spend the defect bound. It does not construct the stationary law or supply the Neumann estimates for a new model. I did not audit all shell and compactness estimates. A small number of new pairs can cost an unbounded amount. Interchanging box size and cutoff limits is unjustified.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. A possible check on any proposed periodization. Look for a nonnegative local cost whose expectation pays for the change of measure at the seam. Stop if the cost stays of surface order in lattice units. Weighted linear projection does not preserve a nonabelian gauge constraint by itself.
- ARGUED (2026-12-22) · Untested. Crystallization for other singular interactions, when smeared charges have compact support and a nonnegative pair correction.
