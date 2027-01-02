---
name: Turning log-concave tails into a convex comparison
does: Lift all even one-dimensional moment comparisons against an independent symmetric series to convex order.
use_when: The comparator has discrete coordinates such as signs and cannot directly serve as a log-concave density.
kind: comparison
field: Banach space probability
status: proved
checked: CHECKED the scalar sandwich, moment constants and finite-sum reduction. The log-concave comparison is used as input.
source: https://arxiv.org/pdf/2612.36381v1#page=3 PDF pp. 3–4, §§1–2, scalar lemma and general theorem, §4 for the constant
found: 2026-12-28
---

## Statement

**PROVED.** In a separable real Banach space let $Y=\sum_i\xi_i y_i$ converge almost surely, with fixed $y_i$ and independent symmetric real $\xi_i$ whose tails $S_i(t)=\Pr(|\xi_i|\ge t)$ are log-concave for $t\ge0$, $S_i(0)=1$. For a symmetric random vector $X$ suppose $\|u(X)\|_{2k}\le D\|u(Y)\|_{2k}$ for every continuous real linear functional $u$ and integer $k\ge1$, $D>0$. There is a coupling with $E[64\sqrt3 D Y\mid X]=X$. Thus $X$ is below $64\sqrt3 D Y$ in convex order, in particular for all continuous convex tests with finite expectations.

## Why it works

**CHECKED.** For one nonzero coordinate set $m=E|\xi|$ and give $\eta$ density $S(|x|)/(2m)$. Log concavity implies $S(t+s)\le S(t)S(s)$ by interpolating both points from zero. Integrating shows $|\eta|\le_{\rm st}|\xi|$. Conversely $\eta$ has law $AR$ for $A$ the size-biased magnitude and independent $R$ uniform on $[-1,1]$. The size bias dominates the original magnitude. Conditional expectation of $2AR$ given $A$ and the sign of $R$ equals that signed magnitude. Hence $\eta\le_{\rm cx}\xi\le_{\rm cx}2\eta$ and
$$ E|\eta|^{2k}\ge E|\xi|^{2k}/(2k+1)\ge3^{-k}E|\xi|^{2k}.$$
Use zero for degenerate coordinates. Independent replacements preserve convex order. In a projected even moment only even powers survive, all nonnegative, costing at most $3^k$ in total. The cosh expansion gives Laplace domination by $\sqrt3 D$ times the smoothed sum. The centered log-concave comparison of Zhao (CITED, rederived with factor 64 in §4) yields convex domination on finite projections. The paper passes to a common coupling via tightness and a countable norming family.

## Limits

One fixed moment or coordinate-wise comparisons do not suffice. For signs the smoother is uniform and the second-moment loss is exact. I did not audit the full dyadic proof of 64 or all infinite-series convergence estimates.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Try only on a symmetrized, already subtracted winding contribution with a demonstrable independent comparator. Test the highest moments first. A finite sign series has bounded projection support, so any unbounded projected target fails immediately. The dilation inside an exponential can also destroy the desired pressure scale. Untested.
