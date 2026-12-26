---
name: Coulomb field transfer between two conditional laws
does: Convert a local mean Coulomb energy error into a pointwise difference of mean fields under event selection.
use_when: One field comes from the original measurements and the other from a fresh localization after selection.
kind: comparison
field: Coulomb screening
status: proved
checked: Codex checked the subtraction signs, singular truncation and powers of scale. The upstream localization estimates were not checked.
source: OpenAI math, [§5, averaged field transfer](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/05-observations.tex#L240-L438), [§3, conditional potentials](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/03-comparison.tex#L638-L711)
found: 2026-12-22
---

## Statement

**PROVED · Version without nuclear sources.** Consider finitely many random points in $\mathbb R^3$ under $P$, data $\mathcal F$, $A\in\mathcal F$ of positive probability and $Q=P(\cdot\mid A)$ extended by fresh labels. Assume the point count is bounded and all displayed expectations exist. Let $K(z)=1/|z|$. Smooth each point $z$ with a radial probability packet supported in $B(z,t_z)$, where $z\mapsto t_z$ has a positive lower bound and Lipschitz constant at most $1/2$. Let $\mu$ be the original $P$-conditional mean packet density given $\mathcal F$. Under $Q$ split the points into core, retained and deleted. Write $c_X$ for the $Q$-conditional mean core measure given fresh patch data $X$, $\sigma$ for the actual retained points smeared radially within $\sqrt3 b$, and $\rho_X$ for a nonnegative comparison density. Take $\rho_X,\sigma$ compactly supported in $L^{5/3}$, almost surely. Fix $y\in\mathbb R^3$ and $a>0$. Put $t=t_y,\ \tau=t/a,\ \beta=b/a$ with $0<t,b\le a/10$. Assume $\epsilon\ge0$ and the following bounds.

- the raw intensity $w$ under $Q$ satisfies $\int_{B(y,4a)}w^{5/3}\le Ca^{-7}$,
- deleted points are at least $ca$ from $y$ for fixed $c>0$, and their expected number is $\le Ca^{-3}\sqrt\beta$,
- $E_Q D(\rho_X-\sigma)\le Ca^{-7}\epsilon^2$ for $D(f)=\tfrac12\int f(K*f)$, and $\rho_X\le Ca^{-6}$ on $B(y,t)$.

Then
$$
 \left|\mathbb E_Q\!\left[(K*(c_X+\rho_X-\mu))(y)\right]\right|
 \lesssim a^{-4}\big[\tau^{1/5}+\beta^{1/5}+\sqrt\beta+\epsilon/\sqrt\tau+
 \tau^2+(\tau+\sqrt3\beta)^{1/5}\big].
$$
Constants depend only on the bounds above.

## Why it works

**CHECKED.** The two towers work because the original selection is measurable before the new labels are drawn. Denote raw, packet, deleted and retained potentials by $R,M,D_0,T$. The left side is the absolute mean of
$$
 (R-M)-D_0-(T-K*\sigma)+K*(\rho_X-\sigma).
$$
Newton's formula eliminates distant smearing. A master packet reaching $y$ has center within $2t$. Hölder with the raw intensity gives $Ca^{-4}(u/a)^{1/5}$ inside radius $u$. Test the signed error against $\min(1/|z-y|,1/t)$, whose squared gradient integrates to $4\pi/t$. Coulomb duality costs $Ca^{-4}\epsilon/\sqrt\tau$. The discarded inner comparison kernel costs $Ca^{-6}t^2$, and retained packets meeting it have centers within $t+\sqrt3 b$.

## Limits

**CHECKED.** Only the mean difference is small. Conditioning on an event outside $\mathcal F$ invalidates the first tower in general. Sending $t$ to zero too fast destroys the energy estimate. The source also treats nuclear singularities with an additional $\tau^{1/2}$ term, which is not needed here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** The two towers remain available when comparing a noisy seam and a new conditional cut. First exhibit an energy dual for a gauge-invariant observable with bounded truncation cost. The Coulomb kernel and shell identity have no supplied Wilson counterpart.
- **ARGUED · Molecular ionization energy bounds (2026-12-22), untested.** Compare a global molecular observation with a new cut around one nucleus. Test the raw intensity away from the nuclei first. A singularity entering the testing ball requires an additional source estimate.
