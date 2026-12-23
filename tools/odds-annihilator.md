---
name: Disk factors for exact marginal cancellation
does: Construct signed changes invisible to all low-cost observations of a binary table.
use_when: A target cell must change without perturbing any affordable marginal, even with unequal odds.
kind: construction
field: Extremal probability and sieve theory
status: proved
checked: Codex rederived the frequency threshold and the positivity test including saturated odds
source: https://hexagonmath.org/2612.05870v1 §3.2–3.4, signed perturbation and finite deletion
found: 2026-12-22
---

## Statement

PROVED (finite form of §3). Let $A$ be the set of failures under a finite product Bernoulli law $\pi$ with probabilities $0<p_i<1$. Set $0<r_i\le\min(1,p_i/(1-p_i))$, $x_i>0$, $\alpha_i=(1-r_i)/(1+r_i)$ and $d=\sum(1-\alpha_i)x_i$. Take a real Schwartz function $g$ supported strictly above $b-d$ for budget $b\ge0$, $f(y)=\int g(s)e^{isy}\,ds$, and $V_i(w)=(r_i+w)/(1+r_iw)$, identically one when $r_i=1$. Form
\[
 T_A=\int_{\mathbb R} f(y)e^{-iy\sum_i\alpha_i x_i}
            \prod_{i\notin A}V_i(e^{ix_i y})\,\frac{dy}{2\pi},
 \quad H_A=(-1)^{|A|}T_A\prod_{i\in A}r_i.
\]
For $C>0$ dominating every $|T_A|$, $\pi(A)\pm\pi(\varnothing)H_A/C$ are probability laws between zero and $2\pi$ agreeing with $\pi$ on every marginal of price at most $b$. If $C=T_\varnothing>0$, the minus law deletes the all-success cell exactly.

## Why it works

CHECKED. Conjugation gives reality. Sum $H_A$ over $A\supset J$. Each free factor becomes $V_i(w)-r_i=(1-r_i^2)w/(1+r_iw)$ or zero. Every surviving frequency is at least $d-\sum_{j\in J}x_j$, so inversion samples $g$ at or below $b-d$ for affordable $J$. This includes the empty set. Inclusion-exclusion gives full marginals. Positivity follows by dividing the product masses by $\pi(\varnothing)$ and comparing odds.

## Limits

A universal $C$ is $\|f\|_1/(2\pi)$, rarely sharp. The hard part for deletion is dominance at the target. PROVED in §3.4 in the paper's strict Airy regime by shifting the contour and bounding the missing factors proportionally to distance from zero. I did not audit the Airy extremal problem or optimality.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open as a falsifier of local moment reconstructions. Try binary centre-flux variables, then check one cube constraint under the perturbed law. New mass on a forbidden flux pattern kills the proposed gauge realization. No direct pressure bound.
