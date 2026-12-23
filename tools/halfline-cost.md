---
name: Variance loss after a Gaussian half-line cut
does: Charge squared variance loss to the log probability cost left after paying for the mean.
use_when: A Gaussian constraint has a moving threshold and the quadratic mean cost was already spent.
kind: bound
field: Probability and spin glasses
status: proved
checked: Codex checked the hazard argument and differential barrier by hand. Lean checked the cleared polynomial in work/Checks.lean, theorem barrier
source: https://hexagonmath.org/2612.05883v1 §4.2, a normal variable conditioned on a half-line
found: 2026-12-22
---

## Statement

PROVED. For a standard real Gaussian conditioned on any half-line of probability $0<P<1$, let $m,d$ be its conditional mean and variance. Then
\[
 (1-d)^2\le \tfrac23(-2\log P-m^2).
\]

## Why it works

CHECKED. Reflect to the event $G\ge-y$. Set $P=\Phi(y)$, $m=\varphi(y)/P$, $u=y+m$, $\omega=mu=1-d$, $K=-2\log P-m^2$. Then $m'=-mu$, $u'=d$ and $d'=m(u^2-d)$. The excess $G+y$ has survival $F(s)=\Phi(y-s)/P$ with strictly increasing hazard $m(y-s)$. Integration of $F(s+t)<F(s)F(t)$ gives $(u^2+d)/2<u^2$, so $d'>0$.

Put $T=ud'/d$. As $y\to-\infty$ the excess scaled by $|y|$ tends in first two moments to a rate-one exponential by dominated convergence, hence $T=\omega(u^2/d-1)\to0$. Differentiation gives
\[
 \frac{dT}{d\log d}=(\omega+T)(2d/T-1)-dT/\omega .
\]
At $T=2/3$ this is $2-3\omega^2-2/(3\omega)<0$ since the subtracted sum has minimum $\sqrt[3]9$. Thus no upward crossing. Now $(\omega^2)'=TK'$, $K'=-2md<0$, and both quantities being compared vanish at $+\infty$. Integrate from the threshold to infinity.

## Limits

This is a one-sided scalar truncation. A general conditioning event does not have the same derivative identities. I did not check the full random pressure limit.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. A planar cut in a whitened Gaussian fluctuation field has this exact cost in its normal direction. Test whether the actual cutoff after gauge fixing is one affine inequality conditional on the rest. Curved cuts and uncontrolled Jacobians invalidate the substitution. No abelian separation here.
