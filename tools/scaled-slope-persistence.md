---
name: Persistence of separated slopes by a scaled quadratic tilt
does: Preserves three groups of supporting slopes through successive pressure approximations without a convergence rate.
use_when: A physical approximation can round a corner but a weaker attractive perturbation is still available.
kind: construction
field: Convex analysis and phase transitions
status: proved
checked: Codex checked the rescaled limit, localization of active generators and quantifier order by a shift-variable proof.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-continuum-temperature-singularity-for-a-radial-pair-potential-September-24-2026/paper.pdf §5, persistence of three gradient groups, and §6, choice of perturbations
found: 2026-12-22
---

## Statement

**PROVED** for physical pressures. **CHECKED** the following version via the shift representation. On $\Omega=(0,\infty)\times\mathbb R$ take a finite convex $P$, a compact neighborhood $W$ of $\lambda_0=(\beta_0,h_0)$ and
$\partial P(\lambda_0)=K=\operatorname{conv}\bigcup_{i=1}^3 K_i$ containing a ball of radius $\gamma>0$ about $g$. Assume nonempty compact convex $K_i$ with nonnegative, strictly ordered second-coordinate projections. Choose $\zeta>0$ so the closed $\zeta$-enlargements still have disjoint projections and no two have convex hull containing $g$.

Consider finite convex $Q$ nondecreasing in $h$. For small $a>0$ assume
\[
 T_aQ(\beta,h)=\max_u\{Q(\beta,h+\beta au)-\beta au^2/2\}
\]
is finite and attained, with all maximizers locally uniformly bounded over the class and $a$. Then some $S,a_*>0$ work for every $0<a<a_*$ and $\|Q-P\|_W\le a^2$. At some $|\lambda'-\lambda_0|\le Sa$ in the interior of $W$, $g\in\partial T_aQ(\lambda')=\operatorname{conv}\bigcup J_i$, where $J_i$ are nonempty compact convex subsets of the respective enlargements with nonnegative second coordinates.

## Why it works

**CHECKED.** Rescale $\lambda=\lambda_0+a\xi$, subtract $P(\lambda_0)$ and divide by $a$. Convex directional derivatives give local uniform convergence to $h_K(\xi)=\max_{v\in K}\xi\cdot v$ before tilting. After tilting the limit is
\[
 \max_{u,v=(s,d)\in K}[\xi\cdot v+\beta_0(ud-u^2/2)]
 =\max_{v\in K}[\xi\cdot v+\beta_0 d^2/2],
\]
where $u$ ranges freely. Compactness of active shifts justifies passage to the maximum. The limit minus $g\cdot\xi$ grows at least as $\gamma|\xi|$, so minimize on a sufficiently large fixed ball to get an interior point.

Track *active* slopes there. An active shift pins all field slopes at the shifted point to $u$ by varying the shift in both directions. Thus any limiting generator maximizes the displayed joint objective with $u=d$, by the supporting inequality for the rescaled $Q$. Strict convexity in $d$ excludes any maximizing mixture of distinct densities. The generators therefore enter the three allowed neighborhoods. Their convex hull is the full subdifferential by the active-branch formula. It must use all three to contain $g$.

## Limits

Choose the **next** mass first, then make the current approximation error at most its square. Summably small motions and enlargements preserve a common ball if every triangle with one vertex in each permitted neighborhood contains that ball. No rate for choosing physical ranges follows. I did not check every physical Kac limit. Uniform approximation alone can round $|h|$ into $\sqrt{h^2+\epsilon^2}$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** Wilson's action cannot be successively perturbed to force a desired corner. The method works as a warning when inferring absence of coexistence from a close pressure approximation. Test the slope error at the scale of the proposed perturbation.
- **ARGUED · Continuum phase transitions (2026-12-22) · untested for finite range.** Iteration needs later attractions at potentially unbounded ranges. Stopping after finitely many steps removes the guarantee.
