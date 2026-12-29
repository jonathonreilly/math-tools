---
name: Axis and diagonal concavity force a quadratic symbol
does: Determine a full inverse covariance from its values on coordinate axes.
use_when: Concavity is available in squared coordinate and squared diagonal momenta but rotation invariance is missing.
kind: rigidity
field: Critical phenomena
status: proved
checked: CHECKED by Codex (the secant-slope argument and an affine-offset extension).
source: https://hexagonmath.org/2612.07484v1 §2.4, Newtonian limit proof, induction
found: 2026-12-27
---

## Statement

PROVED for zero offset. CHECKED extension. Let $f$ be finite on $\mathbb R^d$, even in each coordinate and nondecreasing in its absolute value. Holding any other coordinates fixed, assume concavity in each $p_i^2$ on $[0,\infty)$ and in $s^2>0$ when $(p_i,p_j)=(s+t,s-t)$ for each ordered pair, $s,t>0$. If $f(re_i)=a+br^2$ for all axes and all $r$, then $f(p)=a+b|p|^2$.

## Why it works

CHECKED. Induct on the number of nonzero coordinates. Fix a remaining vector $z$ so the formula is known when one of the chosen pair is zero. As a function of $u=x^2$, $f(x,y,z)$ lies above the line $a+b(u+|z|^2)$. Concavity on an unbounded half-line forces every secant slope to be at least $b$. Comparing to $u=0$ proves the full lower bound. On a diagonal subtract $a+b(2s^2+2t^2+|z|^2)$. This nonnegative concave remainder vanishes at the interior point $s=t$. It must vanish identically. Squeeze equal coordinates by monotonicity.

## Limits

CITED antecedents in the paper include reflection positivity. Its derivation of an axis limit uses a fixed state and a separate uniform comparison near the axes. A bounded frequency interval does not supply the slope argument. The elementary induction does not prove the antecedents.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no gap inference. Even exact quadratic rigidity allows $a=0$. A continuum of masses in a composite-field spectral measure normally spoils exact axis affinity. Check that condition first.
