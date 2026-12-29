---
name: Uniform long secants by quantile duality
does: Turn one-sided chord bounds for a potential into drift limits uniform in the starting time and a bound on successive changes of speed.
use_when: A localized object has no usable center of mass and only causal lines admit a convexity estimate.
kind: decay-and-gaps
field: Nonlinear waves
status: proved
checked: Codex checked the causal minimizers, dyadic sum, two uniform bounds and alternation budget by hand.
source: https://doi.org/10.5281/zenodo.25653650 (pp. 4 and 6–7, equations (6)–(8) and (16)–(19), Theorem 1)
found: 2026-12-26
---

## Statement

PROVED mechanism. Let \(F\) be globally Lipschitz and \(C^1\) on \([0,\infty)\times\mathbb R\), convex in space, with \(F_x(t,-\infty)=0,F_x(t,+\infty)=M>0\). Assume \(F_x\) is nondecreasing along rays of velocity \(+1\) and nonincreasing along rays of velocity \(-1\). On each segment of duration \(T\ge1\) and velocity in \([-1,1]\), let \(F\) exceed its endpoint chord by at most \(CT^{1-\rho}\), \(0<\rho<1\). If for two fixed labels \(0<\alpha<\beta<M\) there are points with \(F_x=\alpha,\beta\) within \(R\) of \(y(t)\) for all \(t\), then
\[
 \lim_{H\to\infty}\sup_{s\ge0}\left|\frac{y(s+H)-y(s)}H-c\right|=0
\]
for some \(c\). No first moment or convergence of instantaneous speed is assumed.

## Why it works

CHECKED. Set \(G_\gamma(t)=\min_x(F(t,x)-\gamma x)\). The derivative limits give minimizers. The ray conditions put a later minimizer inside the forward cone of an earlier one. Join them and use the infimum on the interior to transfer the chord bound. For the slope \(L\) of \(G_\gamma\) and initial piece \(I\) of \(J\) of length at least one,
\[
 L(I)\le L(J)+K|I|^{-\rho},\qquad K=2^{1-\rho}C/(1-2^{-\rho}).
\]
First double lengths with a last step of ratio at most two, summing the geometric errors. For terminal pieces the sign reverses. Use the common span to get \(L(I)\le L(J)+K(|I|^{-\rho}+|J|^{-\rho})\) for ordered disjoint intervals.

Bounded slopes from zero have a limit \(\ell_\gamma\) since each is at most the liminf plus the vanishing error. Fixed starts have the same limit by Lipschitz continuity. Now
\[
 L([0,s+H])-KH^{-\rho}\le L([s,s+H])\le \ell_\gamma+KH^{-\rho}.
\]
Both ends converge uniformly in \(s\ge0\). Testing the two minimizing problems at each other's points sandwiches \((G_\alpha-G_\beta)/(\beta-\alpha)\) between the two quantiles. Hence \(c=(\ell_\alpha-\ell_\beta)/(\beta-\alpha)\).

## Limits

CHECKED. Write \(a=\beta-\alpha\). If the two sets of slopes have diameters \(B_\alpha,B_\beta\), pairs \(I_1<J_1<\cdots<I_n<J_n\) with every speed change at least \(\eta>0\) satisfy
\[
 n\le 8(B_\alpha+B_\beta)/(3a\eta)
\]
when every length is at least \(H\ge1\), \(4R/H\le\eta/4\), \(2KH^{-\rho}\le a\eta/8\). A rise forces the first slope up by \(a\eta/2\), a fall forces the second up by that amount. For each label, the loss between retained pairs is at most \(a\eta/8\) regardless of the gap. This counts successive pairs only. The lower convergence estimate has no automatic polynomial rate.

PROVED application. With densities \(e_t=-p_x,\ p_t=-j_x,\ |p|\le e\) and integrable tails, take \(F_x=\int_{-\infty}^x e,\ F_t=-\int_{-\infty}^x p\). In the kink application exterior labels cut off mass \(O(d^2)\) on each side, so both slope ranges are \(O(d^2)\) by momentum conservation. Integrating quantiles between the labels gives bounded endpoint error despite a growing exterior radius. With \(\rho=1/3\) the result is \(O(d^2/\eta)\) changes on lengths at least \(C\eta^{-3}\).

## Tried on

- Yang–Mills (2026-12-26). ARGUED. If applied to a logarithmic spectral potential, the first test is a two-level trace with arbitrarily small splitting. Convexity and a stable drift coexist with arbitrarily slow relaxation, so drift alone cannot imply a gap.
- Asymptotic stability of the \(\phi^4\) kink (2026-12-26). PROVED for the long-secant conclusion in the paper. Instantaneous convergence would require bounding short excursions too.
