---
name: Asymmetric induction with a monotone quadratic root
does: Reduce a symmetric noise inequality to a tilted two-point bound and scalar comparisons on a restricted set of mean gaps.
use_when: A reflection cancels a freely chosen odd correction and induction supplies only lower bounds for both children.
kind: local-to-global
field: Analysis of Boolean functions
status: conditional
checked: CHECKED by Codex by hand for the averaging, monotonicity and reflection steps. Parameter certificates not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hellinger-contraction-with-arbitrary-Boolean-output-bias-September-24-2026/main.pdf §3, especially scalar inequalities and averaging, Appendix B
found: 2026-12-22
---

## Statement

**PROVED implication.** Fix $0<\rho<1$, $s=\sqrt{1-\rho^2}$, $\delta=(1-\rho)/2$. On uniform finite sign cubes let $T_\rho$ flip bits independently with probability $\delta$. Let $G:[0,1]\to[0,\infty)$ be bounded, $B:[-1,1]\to[0,\infty)$, $L,\Lambda,\mu>0$, $0\le\alpha\le1$, $k=s/(2L)$. Assume
$$\max(\alpha,1-\alpha)/\Lambda+k\sqrt{\mu/\Lambda}\le1.$$
For $0\le p_0\le p_1\le1$ set $p_u=(1-u)p_0+up_1$,
$D=(G(p_\delta)+G(p_{1-\delta})-G(p_0)-G(p_1))/2$, $S=\alpha G(p_1)+(1-\alpha)G(p_0)$. Require
$$D\ge0,\quad D(S+\Lambda D)\ge\mu s^2[p_1-p_0-(G(p_1)-G(p_0))/(4L)]^2.$$
For $Q=\alpha y+(1-\alpha)t$ set
$$R_x(y,t)=\tfrac12(y+t)+\frac{\sqrt{Q^2+4\Lambda\mu[x-k(y-t)/2]^2}-Q}{2\Lambda}.$$
Assume $E G((1+T_\rho f)/2)\ge s B(Ef)$ on a base of increasing Boolean functions. For every other increasing Boolean $f$ of mean $m$ require an active split into sections of means $m\pm x$ with $R_x(B(m+x),B(m-x))\ge B(m)$. Then the same expectation bound holds for all increasing Boolean $f$.

## Why it works

Apply the pair bound to the noisy section probabilities. They are ordered and $E(p_1-p_0)=x$. Cauchy on $\sqrt D,\sqrt{S+\Lambda D}$ gives $e(Q+\Lambda e)\ge\mu[x-k(y-t)/2]^2$ for $e=ED/s$, $y,t=EG(p_1)/s,EG(p_0)/s$. Thus the normalized parent is at least $R_x$. Both partial derivatives are bounded below by half the slack in the first assumption, by bounding the signed difference divided by the radical by $1/(2\sqrt{\Lambda\mu})$. Extend by continuity at zero. Induct on active coordinates.

**CHECKED.** If $G(p)+G(1-p)=2H(2p-1)$, averaging with $-f(-x)$ gives $E H(T_\rho f)\ge s(B(m)+B(-m))/2$. The odd part has disappeared after helping the induction.

## Limits

The paper uses $H(z)=\sqrt{1-z^2}$, up to three active bits as base, and a least active correlation. Its particular scalar data cover $0<s\le0.84$. Extending to unordered functions uses a separate compression. The scalar profiles and interval arithmetic are PROVED as reported by the manuscript, not independently certified here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. The required ordered sections of a product measure already fail as a generic description of Wilson links.
- ARGUED (2026-12-22) · Untested. For multi-output noise stability, test an odd correction along a two-label face. Failure of monotonicity of the root prevents substituting child bounds.
