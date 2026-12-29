---
name: Moving all poles to the negative half-line
does: Certify that positive columns admit one latent coordinate and increasing positive-coefficient fractional responses.
use_when: The columns agree in order but may have different nonlinear calibrations.
kind: algebraic
field: Projective geometry and statistics
status: proved
checked: Codex checked sufficiency from one reference column including affine poles at infinity.
source: https://hexagonmath.org/2612.06699v1 §2 Theorem 1B
found: 2026-12-26
---

## Statement

PROVED. Let a finite strictly positive real matrix have at least two columns and at least four distinct entries per column. It has a representation $Y_{ip}=(a_p+b_p u_i)/(1+c_p u_i)$ with $u_i\ge0$, $a_p,b_p,c_p>0$ and $b_p>a_pc_p$ iff the following test passes. Fix a reference column $x$. For each other column $y$, $[1,x,y,xy]$ (entrywise product) has rank three and a null vector $(-\beta,-\alpha,\delta,\gamma)$ with $\alpha\delta-\beta\gamma>0$ and $\gamma x_i+\delta$ all strictly of one sign.

## Why it works

CHECKED. Necessity follows by composing each response with the inverse reference response. Clearing the denominator gives the null relation. Multiplying rows by the denominator reduces the four columns to quadratics spanning $1,x,x^2$ by invertibility. For sufficiency shift $x$ to $v=x-\min x$. All column maps are increasing with no pole on $[0,\max v]$. Choose $V>\max v$ before the first positive pole, or any larger finite number if none. Use $u=v/(1-v/V)$. Negative poles, poles beyond $V$ and infinity all move to negative numbers. Normalize the new denominators at zero. Positive intercept and positive derivative imply $b>ac>0$.

## Limits

Exact equalities only. Rank alone misses orientation and poles. Ties must be preserved. The coordinate is not unique. No data or statistical error claims checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no gap use seen. Four responses at different couplings could falsify a proposed scalar fractional closure, but there is no reason to assume that closure.
