---
name: Financing a quadratic comparison with complementarity slack
does: Obtain strict aggregate uniqueness from a signed local comparison by paying its negative part with known marginal moments.
use_when: Two paths share histories, a constraint binds on different events and the joint distribution evolves.
kind: comparison
field: Dynamic economic equilibrium
status: proved
checked: CHECKED the slack inequality, time shift and charge elimination by hand. No interval grids or programs reproduced.
source: https://hexagonmath.org/2612.09692v2 §§6.2 and 6.4, equilibrium comparison and pointwise cost
found: 2026-12-29
---

## Statement

PROVED in the paper's model. CHECKED sufficient abstract form. In discrete time let $0<\beta<1$, $S>0$, deterministic positive $r,R,e$, deterministic $v$, adapted $X,M$ and positive consumptions $c,u$. A prime advances time, $Z=X'$ is known now, $X_0=0$, $\mathbb E X=Sv$, and $y=u-c=rX-Z+Mv$, $R-r=ev$. Set $\lambda=1/c,\mu=1/u,W=\lambda\mu$,
$$D=\lambda-\beta R'\mathbb E_t\lambda',\qquad D_u=\mu-\beta r'\mathbb E_t\mu'.$$
Assume both slacks nonnegative, $\mathbb E_t W'\ge\mathbb E_t\lambda'\mathbb E_t\mu'$, and on $Z>0$, $D_u=0$, $Z\mu\le A$, while on $Z<0$, $D=0$, $-Z\lambda\le A$, for constant $A>0$. Use nonnegative weights with $H',L'$ known now and $AL\le H$. All discounted sums and shifts below must be absolutely integrable. Then $\sum_{t\ge0}\beta^t\mathbb E I_t\le0$ where
$$I=W\{H'y^2-H'Mvy+(H-H')rXy+L'Z^2-\beta RrLX^2\}+evH\lambda X.$$
If $I_0\ge0$ and for every later date some deterministic $\tau>0$ and integrable $B$ satisfy $I-e\tau vX\ge-e\tau Sv^2 B$ and $\mathbb E B<1$, then $v$ vanishes at every date.

## Why it works

CHECKED. Put $\mathcal L=(D-D_u)Z\ge0$. Expanding one slack on each sign event yields
$WZ^2\le\beta^2R'r'\mathbb E_t W'Z^2+A\mathcal L$.
Multiply by $L'$ and shift. The allowed expense $H'\mathcal L$ cancels against the Euler difference times $H'Z$, using $\lambda-\mu=Wy$. Averaging the local charge leaves $e\tau Sv^2(1-\mathbb E B)$.

The paper uses $A=24$ and $B=h_i+mb$ with labor state $i$ and current reference wealth $b$. Only their marginal probabilities and mean wealth are needed. Divide by $v^2/(cu)$ away from $v=0$ and minimize a quadratic in $y/v,X/v$ on the feasible half-plane. Treat the homogeneous case separately.

## Limits

The interval tests for the stated economies are computer-assisted PROVED by the paper only. The argument needs a positive margin for every possible competing path. The paper also constructs two paths in a different five-state example.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worth testing as an averaging device. In a comparison of two slab laws try paying a negative local term by an affine function of a gauge-invariant plaquette statistic with known expectation, retaining a positive surplus for neutral excitations. First test two laws matching that statistic but differing in winding. If the pointwise inequality fails for either or the mean cost reaches the surplus, stop. No Wilson counterpart of the slack identity has been established. Open.
