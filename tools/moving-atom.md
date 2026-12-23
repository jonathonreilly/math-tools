---
name: Persistence of a two-atom variational minimizer
does: Upgrade a stationary two-atom trial to an exact minimizer through a phase transition.
use_when: A convex functional on probability laws acquires a second support point of zero initial weight.
kind: comparison
field: Spin glasses and variational analysis
status: proved
checked: Codex checked the derivative signs and compact complement argument. No interval computations replayed.
source: https://hexagonmath.org/2612.05760v1 §6 Frank–Wolfe bound and directional derivatives, §7 local sufficiency lemma
found: 2026-12-22
---

## Statement

PROVED in the paper for the zero-field pure $p$-spin Parisi functional, integer $p\ge3$. CHECKED portable sufficient form of that argument. Let $P_t$ be convex on laws on $[0,1]$. At $\mu_t=x_t\delta_0+(1-x_t)\delta_{q_t}$ assume the right derivative toward any law $\nu$ is $\int D_t(u)d\nu(u)$, with $D_t$ continuous. Then
$$P_t(\mu_t)+\min D_t\le\inf_\nu P_t(\nu)\le P_t(\mu_t).$$
Suppose as $t\to0$ that $x_t\to1$, $q_t\to q_*\in(0,1)$, $D_t\to D_0$ uniformly and $D_0>0$ off $\{0,q_*\}$. Require $D_t(0)=D_t(q_t)=0$, $D_t$ nondecreasing on a fixed right neighborhood of zero, and $D'_t(q_t)=0$ with $D_t$ convex on a fixed neighborhood of $q_*$. Then $\mu_t$ minimizes for all sufficiently small $t$. Strict convexity gives uniqueness.

## Why it works

The tangent inequality yields the lower bound. Around zero use monotonicity, around the moving contact use its horizontal tangent, elsewhere retain a strictly positive compact minimum. In the source $\xi(u)=\beta^2u^p/2$, $D'=\xi''(u)(u-\Gamma(u))/2$ and $0\le\Gamma\le\xi'$. Thus $\xi'\le u$ holds uniformly near zero for bounded $\beta$, despite the degenerate contact. At the other contact solve the mass equation and $\Gamma(q)=q$ after removing the factor $1-x$ from the position equation. Strict slope $\Gamma'<1$ there gives a local minimum with persistence by continuity.

## Limits

Stationarity alone has no control over a third contact. The paper uses CITED Parisi convexity and variation theory. I did not verify the entire branch construction or all parameter ranges. A small error per site in a pressure may still swamp a finite volume difference.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a convex relaxation of competing flux laws, examine the insertion cost of one extra sector. Stop if the two volumes require separate extensive tangent errors, or if no exact relaxation exists. No Wilson variational equality is supplied.
- ARGUED — useful for testing where finitely many overlap atoms cease to suffice in mixed spin glasses.
