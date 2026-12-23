---
name: Two-moment bound for sequential Hellinger loss
does: Bound the total loss of affinity using a scalar process with two conditional moment bounds and explicit errors.
use_when: A few large conditional discrepancies coexist with many small ones and transition laws depend on the past.
kind: multiscale
field: Probability and statistical mechanics
status: conditional
checked: CHECKED extension by hand, ordered-ring inequalities kernel checked in work/Overlap.lean
source: https://hexagonmath.org/2612.05837v1 Lemma 14 p. 15 (inspiration), extension and Lean scope in coverage.md
found: 2026-12-22
---

## Statement

CHECKED conditional extension of the two-power argument. This result is derived here. The source proves a product occupation bound. Let $P,Q$ be probability laws revealed in $N$ successive observations with conditional densities $p_i,q_i$ against a common reference on the next observation, given each history through $i$. Use measurable kernels on standard Borel spaces. Let $K_i$ integrate the next step with density $\sqrt{p_i q_i}$, $\nu_0$ unit mass at the empty history, $\nu_{i+1}=\nu_i K_i$, $h_i=1-K_i1$. Then $\nu_N1$ is the affinity $\int\sqrt{dP\,dQ}$.

Take nonnegative adapted real $X_i$, $X_0$ fixed, finite moments in the expressions below, $0<d\le1$ and nonnegative integrable predictable errors $a_i,e_i,f_i$. With $x=X_i,\ r=\min(x,1)$ require $\nu_i$-a.e.
$$h_i\le a_i+r^4,\qquad K_i X_{i+1}^2\le x^2+e_i,\qquad K_i X_{i+1}\le (1-d)x+f_i.$$
For $V(x)=3x^2-x^4$ on $[0,1]$ and $V(x)=2x$ above one,
$$2d(1-\nu_N1)\le V(X_0)+\sum_{i<N}\nu_i\!\left[3(1-r^2)e_i+2r^3f_i+2d a_i\right].$$
The first bound may use $\frac12\int (p_i-q_i)^2/(p_i+q_i)$ in place of $h_i$ with $0/0=0$.

## Why it works

For $0\le r\le1$ the quadratic $G_r(t)=3(1-r^2)t^2+2r^3t$ majorizes $V(t)$ for $t\ge0$ with equality at $r=\min(t,1)$. Below one the difference is $t(t-r)^2(t+2r)$. Above one it is $3(1-r^2)t(t-1)+t(1-r)^2(1+2r)$. Integrate this majorant at the current $r$. The first moment earns $2dr^3x\ge2dr^4$. Integrate over histories and telescope, since $\nu_i h_i=\nu_i1-\nu_{i+1}1$. Discard the terminal nonnegative potential. For the density comparison factor $p-q$ as a difference of squares and use $(\sqrt p+\sqrt q)^2\ge p+q$.

An independent way to find the potential is to integrate the paper's minimum of two powers. Here $V(x)=3\int_0^1 b\,\min(x^2/b,x/\sqrt b)\,db$, splitting at $b=x^2$ when $x<1$.

## Limits

The geometric-mean kernels have mass at most one. Normalizing each kernel loses the telescoping identity. If the state starts at zero, forbidding any second-moment injection forces it to stay zero. Setting $a_i=h_i$ is always possible and buys nothing. Lean checks the two polynomial inequalities, the local charge, summation, four-axis arithmetic, triangular bound, binary identity, preservation obstruction and sign test. The probability identities and any application are outside that formalization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Open. For two copies of a half slab compare endpoint data before and after switching the right endpoints. The affinity is the rectangular purity. See coverage.md for the exact budget, a failed likelihood-ratio choice and the physical-scale test. No group-specific drift estimate is supplied.
