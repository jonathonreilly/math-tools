---
name: Weighted dominance volume per logarithmic scale
does: Assign finite scale-independent mass to a cone of dominated plans by integrating across one logarithmic unit.
use_when: A fixed bounding box biases comparisons or an unrestricted homogeneous integral diverges along every ray.
kind: comparison
field: Measure theory and production economics
status: proved
checked: CHECKED by Codex by integrating both densities and disintegrating the cone along the first input.
source: https://doi.org/10.5281/zenodo.25652394 §§3–5, Propositions 1–3 and Appendix A, Lemma 1
found: 2026-12-26
---

## Statement

**PROVED.** For $m,s\ge1$, $x\in(0,\infty)^m,y\in[0,\infty)^s$ take positive weights $\alpha,\beta$ each summing to one within its group and positive prices $\lambda_i$. Write $Q(y)=\prod y_j^{\beta_j}$ and choose $X(x)=\prod x_i^{\alpha_i}$ or $\lambda\cdot x$. The unique Borel measure assigning $\{x'\ge x,0\le y'\le y\}$ mass $Q(y)/X(x)$ has zero boundary mass at zero outputs and density
\[
\prod_j\beta_j y_j^{\beta_j-1}\ \times\
\begin{cases}\prod_i\alpha_i x_i^{-1-\alpha_i}&\text{product},\\
m!\prod_i\lambda_i/(\lambda\cdot x)^{m+1}&\text{cost}.\end{cases}
\]
For a measurable cone $K$ and positive continuous degree-one size $h(x)$, the mass in $0<l\le h(x)<u$ equals $\log(u/l)$ times the mass at $1\le x_1<e$. This rate is finite for the dominance closure of positive multiples or nonzero nonnegative combinations of finitely many plans.

## Why it works

**CHECKED.** The dominance rectangles are a generating intersection class with a finite-mass exhaustion. Integrate the cost density one input at a time. Set $(x,y)=t(1,\xi,\zeta)$. The degree $-(m+s)$ cancels the Jacobian down to $dt/t$, whose integral between $l/h(1,\xi)$ and $u/h(1,\xi)$ is independent of the slice. For finiteness use $h(x)=\min_i x_i/\underline x_i$ with $\underline x_i$ the smallest observed input. In the unit strip the sum of production coefficients is below $e$, so outputs are bounded by $e$ times their observed maxima and inputs bounded below.

## Limits

Common weights are essential. The unrestricted cone volume diverges for positive rate. The gauge independence uses exact conicity. The paper's numerical examples were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Running coupling breaks the simultaneous scaling identity. A scale average alone does not pick the required physical side.
