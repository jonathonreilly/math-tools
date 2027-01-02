---
name: Binary posterior tilting for entropy differences
does: Control a sum of independent centered bounded variables and an asymmetric bias by the same binary information cost.
use_when: A common binary signal creates a product-law density whose factor cancels the posterior denominator.
kind: bound
field: Information theory
status: proved
checked: CHECKED here, posterior normalization, the zero-density set and the signed derivative estimate
source: https://arxiv.org/pdf/2612.36420 Lemma 1, equations (60)–(63), pp. 14–15
found: 2026-12-27
---

## Statement

PROVED. For $|t|\le1$ set $g(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2$, with $0\log0=0$. Let $0\le Q\le1$, $\mathbb E Q^2<1$, and $F(t)=g(t)-\mathbb E g(Qt)$. If $R,S$ are independent, centered, and in $[-1,1]$, then
$$\mathbb E|R+S|\le1,\qquad F(\mathbb E|R+S|)\le\mathbb EF(R)+\mathbb EF(S).$$
Also for $0\le b<1$, $0\le m\le1-b$, $0\le x\le1$, with $p_\pm=(1\pm b)/2$, $u_\pm=m/(1\pm b)$,
$$F(m+bx)\le p_+F(u_+)+p_-F(u_-)+F(x).$$

## Why it works

CHECKED. For fixed $q$, draw a fair sign $Z$. Independently given $Z=z$, tilt each marginal by $1+zr$ or $1+zs$. They normalize by centering. Joint density relative to the product is $1+rs$, posterior mean $(r+s)/(1+rs)$. At zero density the numerator vanishes too. Thus the mean absolute posterior under the joint law is exactly $\mathbb E|R+S|$. Pass $Z$ independently through a sign channel of correlation $q$. The information about $Z$ in an observation given the channel output equals the expected $g(t)-g(qt)$ at its posterior mean. The sum for separate observations exceeds the joint information by their conditional mutual information given the output. This cost is even and convex by its nonnegative even-power series. Apply Jensen and average in $q$.

For the second bound take four probabilities $P_{\sigma,\eta}=p_\sigma(1+\eta u_\sigma)(1+\eta\sigma x)/2$ for signs $\sigma,\eta$. The mixed terms cancel on summation. Compare with the $\eta$-flip and project to $\eta$. Half the relative entropy dominates $d\,\mathrm{atanh}(d)$ for $d=m+bx$. Expanding it gives $\sum p_\sigma u_\sigma\,\mathrm{atanh}(u_\sigma)+x\,\mathrm{atanh}(x)$ plus $x\sum\sigma p_\sigma\mathrm{atanh}(u_\sigma)\le0$ by monotonicity of $\mathrm{atanh}(t)/t$. Scale $m,x$ by $q$, divide by $q$, integrate from $Q$ to 1 and average. Endpoints follow by continuity.

## Limits

Giving up independence can even violate the first range bound (take identical fair signs). The calculation handles common reconstruction. Other decoder cases and the numerical transition thresholds were not checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. For a binary center twist, try conditioning two halves on the twist. Check whether their likelihoods still share boundary holonomies. A residual conditional dependence invalidates the subadditivity step, and the center alone misses neutral modes.
