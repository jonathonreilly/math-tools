---
name: Lifting an instability witness through a fast block
does: Carry an indefinite Lyapunov certificate through singular dimension growth and exclude convergence to a specified equilibrium.
use_when: A reduced system has a rational witness and extra fast coordinates introduce a large off-diagonal block.
kind: construction
field: Dynamical systems
status: proved
checked: CHECKED by Codex by block multiplication and a closed-ball version of the category argument.
source: https://doi.org/10.5281/zenodo.25652666 §2.3, pp. 6–7, steps 2–4
found: 2026-12-26
---

## Statement

**PROVED** (abstracted from the insertion step). For real square $J$ call symmetric $P$ a witness if $J^TP+PJ\succeq\alpha I$ for some $\alpha>0$ and $v^TPv>0$ for some $v$. Take fixed real compatible blocks with $F$ invertible and $F^TQ+QF\succ0$ for symmetric $Q$. If $A-BF^{-1}C$ has witness $P$, so does
\[
J_\epsilon=\begin{pmatrix} A&B/\epsilon+B_0\\ C&F/\epsilon+D_0\end{pmatrix}
\]
for every sufficiently small $\epsilon>0$. The conclusion survives a sufficiently small norm perturbation at each such $\epsilon$.

If a $C^1$ field on $\mathbb R^n$ has this witnessed derivative at an equilibrium in a bounded open set where every forward orbit exists and remains, some orbit there fails to converge to that equilibrium.

## Why it works

**CHECKED.** Put $S=BF^{-1}$, $T=\left(\begin{smallmatrix}I&-S\\0&I\end{smallmatrix}\right)$. The top blocks of $TJ_\epsilon T^{-1}$ are $A-SC$ and $(A-SC)S+B_0-SD_0$. Its bottom right is $F/\epsilon+D_0+CS$. With metric $\mathrm{diag}(P,Q)$ the symmetric derivative has off-diagonal norm $K$ independent of $\epsilon$. Bottom coercivity above $K^2/\alpha$ suffices by completing the square. Pull back by $T$ and use the original positive direction with zero fast component.

On a small **closed** ball the derivative of $z^TPz$ for differences of two orbits is at least $\alpha\|z\|^2/2$ by integration on the chord (use the lifted witness and its own $\alpha$). If all orbits converged, the closed sets of starting points staying in this ball after integer time $n$ would cover a smaller closed ball. Baire gives interior. The time-$n$ flow is locally open by backward uniqueness and local existence, hence a whole ball of points stays forever. Pick two differing along $v$. Their positive quadratic difference grows at least exponentially, impossible.

## Limits

An open trapping ball would not justify the closed-set step as printed. Positive linear instability alone does not assert a periodic orbit. The source's particular rate choices and base matrix were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct application identified. A singular flow model of blocking would first have to preserve a bounded open set and exhibit a positive direction at a purported attracting fixed point. Untested.
