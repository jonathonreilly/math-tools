---
name: Testing mean-field log Sobolev rates with several species
does: Recover the limiting unrestricted constant by allowing differently labeled product perturbations under one mean force.
use_when: Symmetric trial functions give good rates but may suppress transverse directions.
kind: decay-and-gaps
field: Mean-field Gibbs measures
status: proved
checked: CHECKED by Codex for the product upper test and a cancellation direction
source: https://arxiv.org/pdf/2612.41399 · §§1–3, Theorem 2.1, Proposition 3.2, §§5–7
found: 2026-12-26
---

## Statement

**PROVED** in the paper. On a fixed flat unit torus with Haar probability $m$ let $V,W$ be continuous, with distributional Hessians on periodic lifts bounded below by $-K_V I,-K_W I$ for finite constants. Assume $W$ symmetric, $W(x,x)=0$. Define
$$dP_N\propto\exp\left[-\sum_i V(x_i)-\frac1{2N}\sum_{ij}W(x_i,x_j)\right]dm^{\otimes N}.$$
Let $r_N$ be the best constant in $r_N\operatorname{Ent}_{P_N}(f^2)\le2\int\sum_i|\nabla_i f|^2dP_N$ for $H^1$ functions, with $\operatorname{Ent}(g)=\int g\log(g/\int g)$. For a probability density $\rho$ put $F(\rho)=\int(\rho\log\rho+V\rho)dm+\frac12\int W\rho^{\otimes2}dm^{\otimes2}$, $F_*=\inf F$.

Take any finite list of probability densities $\rho_s$ with $\sqrt{\rho_s}\in H^1(m)$, weights $\theta_s>0$ summing to one and $\bar\rho=\sum\theta_s\rho_s$. Define
$$G=F(\bar\rho)-F_*+\sum_s\theta_s\int\rho_s\log(\rho_s/\bar\rho)\,dm,\quad
D=\sum_s\theta_s\int|2\nabla\sqrt{\rho_s}+\sqrt{\rho_s}\nabla(V+W*\bar\rho)|^2dm,$$
where $W*\rho(x)=\int W(x,y)\rho(y)dm(y)$. Then $\lim r_N=\inf_{G>0}D/(2G)$ over all such lists. Restricting $f$ to permutation-invariant functions gives the one-species infimum instead. Positivity of the latter implies positivity of both.

## Why it works

**CHECKED.** Give $\theta_sN+O(1)$ coordinates independent density $\rho_s$. Entropy per particle relative to $P_N$ tends to $G$ using the free energy limit. Off-diagonal pair expectations factor and the diagonal error is $O(1/N)$. For smooth strictly positive trials, conditioning on $x_i$ leaves a force average of independent bounded terms with variance $O(1/N)$, yielding Fisher information per particle $D$. Opposite perturbations $\rho_\pm=\rho(1\pm\epsilon u)$ with equal weights, $\int u\rho=0$ and $|\epsilon u|<1$ cancel exactly from the force. They still pay entropy. §7 gives strict separation for repulsive cosine interaction.

**PROVED** lower-bound route. Reveal coordinates in random order, treating remaining marginals as species. Sum the variational inequality with controlled force errors to obtain a defective inequality. For bounded tests separate influential labels from Gaussian fluctuations. Finally remove the defect in two entropy regimes.

## Limits

The number of species is unrestricted. Replacing the potential by an $N$-dependent or sparse interaction invalidates the stated result. I did not independently check equilibrium coercivity, all Gaussian approximation estimates or the strict cosine inequality.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), diagnostic.** Test opposite deformations in two equally sized boundary regions that leave the proposed collective coordinate fixed. A cheap direction outside the chosen symmetric class invalidates a sharp rate transfer. The Wilson interaction has fixed local degree, and the gradient diffusion rate here is not the physical time gap.
