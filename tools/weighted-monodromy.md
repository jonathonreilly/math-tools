---
name: Weighted Lyapunov–Perron correction over one period
does: Solves a forced iteration at a specified exponential rate by choosing finitely many initial coordinates.
use_when: The period map is a strict contraction plus a compact operator and a dense family of initial corrections is available.
kind: multiscale
field: Partial differential equations and dynamics
status: proved
checked: CHECKED the weighted sums and two-dimensional example. The source's profile computation was outside this check.
source: https://github.com/tristanbuckmaster/navier-stokes/blob/bde3c3d81e8cf2a571cc29e90fab9d3b3231607e/paper/finite-time-blow-up-navier-stokes.pdf#page=19 · Alpöge and Buckmaster, Proposition 4.3 and Lemmas 4.4–4.6.
found: 2027-01-01
---

## Statement

**PROVED.** Let $M=A+K$ be a bounded operator on a complex Banach space with $\|A\|\le a<1$ and $K$ compact. Use complexification for real data and a real operator. Choose $a<\theta<1$ whose circle misses the spectrum. Let $P$ be the Riesz projection for $|z|>\theta$. On $\operatorname{ran}P$ let $M_P=M|_{\operatorname{ran}P}$. Take any finite-dimensional $E$ on which $P$ is an isomorphism onto its range $\operatorname{ran}P$. Such an $E$ can be chosen in any dense linear subspace. For $\sup_j\theta^{-j}\|f_j\|<\infty$ the recursion $x_{j+1}=Mx_j+f_j$ has exactly one solution of rate $O(\theta^j)$ with $x_0\in E$. Its weighted norm is bounded by a constant times that of the forcing. The source obtains $a=e^{-S/4}$ on divergence-free homogeneous $H^1$ from a repeating Navier–Stokes profile of period $S$.

## Why it works

**PROVED.** The essential spectral radius is at most $a$. Outside a larger circle there are finitely many poles with finite multiplicities. Projection of a dense subspace onto a finite-dimensional space is surjective. Sum
$$ Px_j=-\sum_{i\ge j} M_P^{-(i-j+1)} P f_i $$
and propagate the complement from $(I-P)x_0$ forward. Both sums converge in the weighted norm since the spectral radii of $\theta M_P^{-1}$ and $M(I-P)/\theta$ are strictly less than one on their respective spaces. Iterating the projected recurrence backwards forces the displayed sum for every solution with that rate.

## Limits

**CHECKED.** A fixed finite family of corrections may miss the required projection. For $M=\operatorname{diag}(1/2,2)$, $\theta=3/4$, $f_j=(0,\theta^j)$, the second entry of $x_0$ must be $-4/5$. Estimates need the norms of the projection, its right inverse and both power sums. Their cutoff dependence matters.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** For a proposed repeated renormalization step, test the range of allowed bare perturbations against the finite-dimensional obstruction. A mismatch rules out tuning with those controls. No uniform splitting of the actual nonautonomous maps has been provided.
