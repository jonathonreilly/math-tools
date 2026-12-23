---
name: Resolving a tie of extrema by a moving integration limit
does: Determine which maximum is higher when the leading integrated derivative vanishes on a common scaling edge.
use_when: A smooth outer maximum competes with a logarithmic transition whose omitted interval is larger than the remainder.
kind: multiscale
field: Singular perturbations
status: conditional
checked: Codex checked the signed endpoint integral, ordering of powers and uniform maximum step
source: https://hexagonmath.org/2612.05892v1 section Strict comparison of two maxima, lemma on the vanishing leading integral
found: 2026-12-22
---

## Statement

PROVED comparison step. Let $q\ge2,p\ge0$ be integers, $n=(p+1)q$, $\lambda=\epsilon^{1/q}\downarrow0$, $\kappa=2\sqrt2/3$, $d_0^{3/2}=\epsilon w/\kappa$, $w\asymp\log(1/\epsilon)$. On a fixed compact interval $I\subset(0,\infty)$ assume uniformly
\[
 P(\lambda u)-P(d_0)=-2\sqrt2\int_{d_0}^{\lambda u}\sqrt t\,J(t,\epsilon)\,dt+O(\epsilon^{p+2}).
\]
Assume $J(\lambda v,\lambda^q)/\lambda^n$ extends to a smooth $B(\lambda,v)$ on a neighborhood of $\{0\}\times[0,\max I]$, with $B(0,0)=\gamma>0$. Suppose $H(\lambda,u)=-2\sqrt2\int_0^u\sqrt v B(\lambda,v)\,dv$ has at $\lambda=0$ a unique nondegenerate interior maximum on $I$. Then $H_+(\lambda)=\max_I H(\lambda,\cdot)$ is smooth near zero and
\[
 \max_{u\in I}P(\lambda u)-P(d_0)
 =\lambda^{n+3/2}H_+(\lambda)+2\gamma\epsilon^{p+2}w(1+o(1)).
\]
Use the first nonzero Taylor coefficient of $H_+$ through degree $q-2$. If all vanish, the outer maximum wins.

## Why it works

CHECKED. Extend the lower endpoint to zero, then add the dropped integral back with a plus sign. Since $d_0/\lambda\to0$, $J\sim\gamma\epsilon^{p+1}$ there. The correction is $(4\sqrt2/3)\gamma\epsilon^{p+1}d_0^{3/2}$. It is independent of $u$ and a uniform remainder perturbs a maximum by at most its sup norm. The implicit function theorem and compactness isolate the smooth maximum. After dividing by $\lambda^{n+3/2}$ the extra term is of order $\lambda^{q-3/2}w$ between degrees $q-2$ and $q-1$.

## Limits

The expansion must be uniform down to the moving lower limit, or one must estimate the integrated error separately. The paper obtains it after subtracting an exact differential from the even part of a fold observable. I did not check the global return estimates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. In a pressure comparison retaining a moving lower renormalization scale, integrate the residual endpoint before discarding it by power counting. Reject if the remainder is merely pointwise or if both couplings and endpoints are already identical. No sign for Wilson data is supplied.
