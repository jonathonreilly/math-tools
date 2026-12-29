---
name: Exact affinity and entropy for spherical mixtures by two ball exits
does: Lift arbitrary bounded spherical tilts to one radius and compare their observable laws by stopped posterior means without an exit-time penalty.
use_when: A hidden field has varying magnitude and its angular output is a mixture of independent spherical exponentials.
kind: comparison
field: Probability and statistical mechanics
status: conditional
checked: Codex derived the radius lift, uniqueness, affinity identity and cutoff by hand. No formal stochastic calculus.
source: https://hexagonmath.org/2612.06694v1 §3 motivates the affinity comparison. LIBRARY stopped-sphere-channel.md for the earlier drift bound inspired by https://arxiv.org/pdf/2612.37339#page=23. The two-exit extension is derived here.
found: 2026-12-26
---

## Statement

CHECKED by hand here. Let $P,Q$ be the output laws from two arbitrary priors on a finite list of vectors $h_i\in\mathbb R^4$, $|h_i|\le R$ for one $0<R<\infty$, with $n$ entries. Given the list, outputs are independent on $S^3$ with densities $f_h(y)=e^{h\cdot y}/M(|h|)$ relative to Haar probability, $M(r)=\int e^{ry_0}d\sigma(y)$. The priors may have dependencies. Each has a unique replacement **as a measure on lists of radius $R$ vectors** yielding the same output law.

Use the replacements as drift priors in the following experiment. Under a reference law observe $n$ independent standard four-dimensional Brownian motions $X_i$ from zero, each stopped on exiting the unit ball at $\tau_i$. For either replacement prior $\pi$ set
$$
 L_t^\pi=\int\exp\sum_i\{z_i\cdot X_i(t\wedge\tau_i)-R^2(t\wedge\tau_i)/2\}\,d\pi(z).
$$
Write $L_t^P,L_t^Q$ for the two likelihoods. Let $\delta_t$ be the difference of posterior means of $z$ (first minus second), $G_t$ the corresponding difference of posterior covariance matrices, and $J_t$ the orthogonal projection on coordinates still active. With $\mathbb E_P$ referring to the first drift experiment, $\mathbb E_0$ to the reference, and $A=\int\sqrt{dP\,dQ}$,
$$
 1-A=\tfrac18\int_0^\infty\mathbb E_0[\sqrt{L_t^PL_t^Q}\,|J_t\delta_t|^2]dt,\qquad
 D(P\Vert Q)=\tfrac12\int_0^\infty\mathbb E_P|J_t\delta_t|^2dt .
$$
At any $T>0$ the omitted tails are at most $n e^{R-R^2T/2}$ and $4n e^{R-R^2T/2}$ respectively. The entropy through $T$ is at most
$$
 \tfrac12 T|\delta_0|^2+\tfrac12\int_0^T(T-t)\mathbb E_P\|J_t G_t J_t\|_F^2dt .
$$

## Why it works

**CHECKED · First exit in parameter space.** Start a separate Brownian motion $W$ at $h$ and stop on hitting radius $R$ at time $\sigma$ (zero on the sphere). Give the exit point $z=W_\sigma$ the reweighted law
$$
 \frac{M(R)}{M(|h|)}\mathbb E_h[e^{-\sigma/2}\mathbf1_{\{W_\sigma\in dz\}}].
$$
For unit $y$ the stopped exponential $e^{W_t\cdot y-t/2}$ is bounded up to exit by $e^R$. Its terminal expectation is $e^{h\cdot y}$. Integrating over $y$ proves normalization, and retaining $y$ proves the mixture identity. Lift independently conditional on the field list. To see uniqueness, let $\rho$ be the signed difference of two replacement laws, rescaled onto unit vectors. Equal continuous output densities imply $\iint e^{R x\cdot y}d\rho(x)d\rho(y)=0$ on the product of unit spheres, with the dot product summed over coordinates. Every term of the exponential expansion is a positive coefficient times a squared tensor moment. All moments vanish, hence $\rho=0$ by polynomial density.

**CHECKED · Second exit in observation space.** All likelihoods are bounded by $e^{nR}$. Terminal likelihoods factor into the output density evaluated at the exit directions times the same $M(R)^n e^{-R^2\sum_i\tau_i/2}$. Under the reference, directions are independent uniform and independent of exit times by rotational symmetry. Thus the terminal likelihood ratio uses only the outputs. CITED Itô's rule gives $dL^\pi/L^\pi=(Jm^\pi)\cdot dX$ with posterior mean $m^\pi$ and the reference driving Brownian differentials. The drift of $\sqrt{L^P L^Q}$ is $-\sqrt{L^P L^Q}|J\delta|^2/8$ and that of $\log(L^P/L^Q)$ under the first experiment is $|J\delta|^2/2$. Take expectations and limits. The log ratio is bounded by $2nR$. In either experiment survival of coordinate $i$ to $t$ costs at most $e^{R-R^2t/2}$ by integrating the other likelihood factors first. Cauchy gives the same bound with geometric weights. Integrate using $|\delta_i|\le2R$.

For the covariance bound differentiate the posterior quotient. Under the first experiment the innovation is $dI=dX-Jm^Pdt$ on active coordinates, with quadratic variation $Jdt$. Then $d\delta=GJ\,dI-\operatorname{Cov}_Q(z\mid X)J\delta\,dt$. The drift contribution to squared active norm from the second term is nonpositive, and stopping drops nonnegative terms. Integrate the remaining quadratic variation twice. The earlier unlifted entropy upper bound follows by the same argument with $|z_i|^2$ inside the likelihood and data processing. It is exact for common fixed radii, possibly different across coordinates.

## Limits

For arbitrary radii the original unlifted path can distinguish the priors even if the endpoint is uniform under both. Test the zero field against a uniform direction at fixed nonzero radius. The lift makes the priors coincide, as required. A large choice of $R$ can make short-time bounds expensive. The identity does not bound the covariance sum. Dropping correlations fails for two lists $(z,z)$ and $(z,-z)$ with $z$ uniform on the radius-$R$ sphere. Their individual outputs agree yet the expected inner products have opposite nonzero signs.

**CHECKED · A second sufficient bound.** Couple the lifted lists divided by $R$ by any joint law of $(x,y)$. Concavity of geometric means gives
$$
 1-A\le\mathbb E\min\left(1,\frac{R(\log M)'(R)}4\sum_i|x_i-y_i|^2\right)
$$
by [the equal-radius calculation](rotated-staples.md). This direction cannot be reversed with a uniform constant even at fixed $R$. Take one list uniform on $m$ equally spaced points on a great circle and the other shifted by $\pi/m$. Coupling distance squared is at least $4\sin^2(\pi/(2m))$. All tensor moments below order $m$ match by summing roots of unity, so the output density difference is at most $2e^R R^m/m!$, by the exponential remainder and $M(R)\ge1$.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED reduction, open estimate. In the periodic Wilson law reveal an opposite slice in blocks with no two links of one block sharing a face. Given the start and the revealed prefix, the next block law is exactly such a mixture with $R=6\beta$. Indeed condition further on every other link and then average with the actual conditional law. Use the affinity identity with the prefix weights in [coverage](../coverage.md). A forest revealed first has Haar law independently of the start by vertex gauge rotations and therefore identical lifted laws. For the first cycle test whether the integral up to $T$ already exceeds the entire loss budget. The tail is explicit. Uniform control of the early interval is missing.
