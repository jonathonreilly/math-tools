---
name: Simultaneous positive logarithmic averages by excision
does: Defeat every nonnegative combination of a finite polynomial dictionary using one measure away from its zeros.
use_when: A continuous relaxation replaces conjugates by freely chosen trace points in an interval.
kind: counterexample
field: Mahler measure
status: proved
checked: CHECKED the excision estimate and the extra-unit-of-mass argument by hand.
source: https://hexagonmath.org/2612.08263v1 §3 finite-dictionary theta-excision theorem and universal degree-12 LP theorem
found: 2026-12-26
---

## Statement

PROVED. For any finite nonempty list of nonconstant integer polynomials $P_j$, there is a compact $E\subset(0,\pi)$ of positive length on which none of $P_j(2\cos t)$ vanish, and their logarithms of absolute value all have normalized integrals over $E$ at least some $\kappa>0$.

Consequently, if real $x>2$ and $v_1,\ldots,v_l\in(-2,2)$ satisfy $|P_j(x)\prod_iP_j(v_i)|\ge1$ for every $j$, one can move $x$ slightly **down** to a rational $x'>2$ and find rational interior nodes $u_i$ with positive rational masses $p_i$ totalling $l+1$ such that $|P_j(x')|\prod_i|P_j(u_i)|^{p_i}>1$ simultaneously.

## Why it works

CHECKED. The normalized integral on the whole interval equals log Mahler measure of $z^{\deg P}P(z+z^{-1})$ by Jensen, hence is nonnegative. With no circle root it is strictly positive since the reciprocal polynomial has nonzero constant term and a root outside. Delete radius-$\delta$ intervals around the endpoints and the union of zeros. For each polynomial with a zero, that deletion removes negative integral of magnitude at least $\delta|\log\delta|-O(\delta)$ at one zero, while all lost positive integral is $O(\delta)$. Finiteness gives one $\delta$. Approximate the resulting probability measure by a rational atomic one with averages above $\kappa/2$. Use it as one extra unit of mass and perturb the original tuple rationally losing less than $\kappa/4$ in every log sum.

## Limits

This obstructs a continuous inequality with nonnegative weights. No new polynomial or algebraic conjugate set follows. The extra mass matters. A dictionary growing with degree need not have uniform slack. The paper starts from the four interior conjugates of Lehmer's exterior trace and integral resultants. I did not replay its formal or enumeration claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no immediate use. Spectral moments are constrained by common transfer data, and the logarithmic integrality input is absent.
- Lehmer's problem (2026-12-26) — PROVED obstruction in the source for finite continuous resultant tests. Try coupling trace nodes by integrality or allowing degree-dependent dictionaries. First check whether the extra mass can still be inserted.
