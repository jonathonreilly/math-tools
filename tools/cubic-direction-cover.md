---
name: Repairing a degenerate cubic secant on an independent support
does: Obtain finitely many integral polynomial directions covering every rational zero of an even cyclic cubic.
use_when: A coordinate vanishes on one summand but the obvious secant can vanish identically at a target.
kind: construction
field: Diophantine geometry
status: proved
checked: CHECKED zero-coordinate charts, even-case correction and the conditional integral conversion by hand.
source: https://hexagonmath.org/2612.08248v1 §3 finite direction cover, even arities and divisibility step
found: 2026-12-26
---

## Statement

PROVED. For even $n\ge4$ put $F(X)=\sum_{i\bmod n}X_i^2 X_{i+1}$. A finite collection of integer polynomial maps, identically solving $F=0$, meets every nonzero rational zero direction at integer inputs. Use vectors freely supported on independent sets of the cycle, and for each $j$ vectors
$$V_i=A r_i\ (i\ne j),\quad V_j=-F(r),\quad r_j=r_{j+1}=0,\quad A=r_{j-1}^2.$$
Include their secants $D(P,Q)Q-D(Q,P)P$ with $D(P,Q)=\nabla F(P)\cdot Q$ and restore each cyclic rotation.

## Why it works

CHECKED. A zero with some null coordinate either has independent support or has a run of at least two nonzeros ending at $j$ before a zero. Clear $j$ to obtain $r$. The missing term is linear, giving $V=AX$. For full support rotate a nonzero gradient entry to an even position (all zero would give $1=(-2)^n$). Let $P$ keep the even coordinates, $Q=X-P$. If $D(X,P)=0$, some even $j\ne0$ has nonzero gradient component, since $X_0\ne0$. Increase $P_j$ by $u=X_{j-1}^2/X_{j+1}$. The change in $F(Q)$ is $X_{j+1}u^2-X_{j-1}^2u=0$, and $Q_0=0$ still. Now $D(X,P)\ne0$. Expansion gives $D(P,Q)=-D(Q,P)=D(X,P)$, so the secant gives a nonzero multiple of $X$. Its bidegree $(2,2)$ allows separate denominator clearing.

## Limits

For **exact** integer outputs the paper uses a CITED simultaneous divisibility theorem of Grechuk. If for each direction map $V(t)$ finitely many polynomial tuples $(m,t,R)$ satisfying $V(t)=mR$ identically cover all integral divisibility pairs, discard identically zero $m$. The domain property forces $F(R)=0$ identically even at specializations $m=0$. At a primitive target the nonzero scale is integral by Bézout. One final free scalar covers all multiples. I did not verify that external theorem or the exceptional odd arities.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. A projective cover has no control of the integration measure.
- Polynomial parametrization of cubic hypersurfaces (2026-12-26) — ARGUED test whether a spare independent coordinate leaves a quadratic correction with a rational second root. Without one, the parity repair fails.
