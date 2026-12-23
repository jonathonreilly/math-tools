---
name: Two-power bound for total occupation above a barrier
does: Control all threshold visits using a critical moment and a contracting lower moment.
use_when: An expected multiplier can be critical while typical paths decay.
kind: multiscale
field: Random matrix products
status: proved
checked: CHECKED conditional extension by hand, including the geometric loss and the sharp obstruction at zero contraction
source: https://hexagonmath.org/2612.05837v1 Lemma 14, p. 15 in §4.6
found: 2026-12-22
---

## Statement

PROVED in the paper for i.i.d. nonconstant $A\ge0$, $E A^\kappa=1$, integer $\kappa\ge1$ and lower exponent $\kappa/2$. CHECKED extension. For adapted nonnegative $X_n$, $X_0=t$ deterministic, suppose for some $0<p<\kappa$ and $0\le\rho<1$ that
$$E_n X_{n+1}^\kappa\le X_n^\kappa,\qquad E_n X_{n+1}^p\le\rho X_n^p$$
almost surely, with $E_n$ conditioning on the past through $n$. For any $b>0$,
$$\sum_{n\ge0}\Pr(X_n>b)\le\frac{\min((t/b)^\kappa,(t/b)^p)}{1-\rho}.$$
For $q>\kappa$, $\sum_n E\min(X_n/b,1)^q\le(q/(q-\kappa))(t/b)^\kappa/(1-\rho)$.

## Why it works

Set $V(s)=\min(s^\kappa,s^p)$. Below the barrier use the first moment inequality for $E_n V$, above it use the second, gaining at least $1-\rho$ per visit. Telescope and discard the nonnegative terminal value. Integrate the bound for barrier $ub$ against $qu^{q-1}du$ on $(0,1)$ to get the second conclusion. Strict Jensen supplies $\rho<1$ for the paper's products. This argument counts returns as well as first exits.

## Limits

At $\rho=1$ the constant process above threshold has infinite occupation. The estimate deteriorates as $\rho\uparrow1$. Marginal laws alone do not imply the two conditional bounds. This check uses no renewal limit.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Open. During exact blocking try a positive scalar measuring a normalized winding contribution outside a controlled set. First test one blocked step conditional on the previous action, retaining the same bulk subtraction on both tori. Reject if a commuting sector forces $\rho\to1$, or a new additive source has nonsummable cost. The [overlap extension](overlap-drift.md) gives one conditional conversion to a trace error. Finding a Wilson state with the requisite drift is open.
