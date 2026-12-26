---
name: Forcing scalar plus compact by paired block comparisons
does: Exclude nonscalar tails of every subspace operator by making one positive combination of its images arbitrarily large relative to its input.
use_when: A norm is defined by coded functionals and the same blocks admit incompatible norming and annihilating evaluations.
kind: rigidity
field: Banach space theory
status: proved
checked: Codex by hand, common labels and the tail scalar estimate including the constant 25
source: https://hexagonmath.org/2612.08146v1 §2 coding lemma, §4 list and comparison propositions, §5 scalar lemma
found: 2026-12-26
---

## Statement

PROVED. Suppose $X$ is a real or complex Banach space with Schauder basis. For every sequence $x_i,y_i$ supported in common successive finite intervals with $\|x_i\|=1,\ \sup_i\|y_i\|<\infty,\ \inf_i\operatorname{dist}(y_i,\mathbb F x_i)>0$, assume
$$
 \sup_{0\le\alpha_i\le1,\ \alpha\text{ finitely supported}}
 \frac{\|\sum\alpha_i y_i\|}{1+\|\sum\alpha_i x_i\|}=\infty.
$$
Then for every closed linear subspace $Y\subset X$ and bounded linear $S:Y\to X$, $S-\lambda\iota_Y$ is compact for some scalar $\lambda$.

## Why it works

PROVED. To build the hypothesis, use leaves nearly annihilating $x_i$ and positively detecting $y_i$. Label each group by an injective code of the outer scale and all preceding root indices. A largest shared label fixes the whole prior history, so all earlier common labels have identical roots. The corresponding evaluations on the first averages cost at most $1/T$ each for $T$ groups, with one bounded exception. The paper's off-scale estimates control the rest. The chosen outer root adds the positive evaluations.

CHECKED. With $P_m$ the basis projections take $Y_m=\ker P_m\cap\ker(P_m S)$ inside $Y$. The supremal distance $\gamma_m$ from $Su$ to the span of unit $u\in Y_m$ tends to zero. Otherwise truncate successive such pairs with summable errors. The coefficient cap and additive 1 make the resulting ratios bounded, a contradiction. For infinite-dimensional $Y$, choose unit $u\in Y_m$ killed by norming functionals of two given unit vectors $x,y$ in that tail. Compare best scalars for $x,u,x+u$. The error is at most $4\gamma_m$, so applying the functional gives $|\lambda_x-\lambda_{x+u}|\le4\gamma_m$, then $|\lambda_u-\lambda_{x+u}|\le8\gamma_m$. Two comparisons give diameter $24\gamma_m$, hence one scalar with operator error $25\gamma_m$. Nested tails give convergence of these scalars. Small norm on a finite-codimension tail yields total boundedness of the image of the unit ball by a finite net in the quotient.

## Limits

The paired comparison is a substantive construction hypothesis. I did not verify all inductive norm estimates or the extension to automorphisms. Finite-dimensional subspaces need no estimate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Fails as a direct Hilbert-space criterion. Orthogonal unit pairs on disjoint blocks give identical norms for all coefficient choices.
