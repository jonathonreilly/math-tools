---
name: Moving a separated site to sum positive drift over scales
does: Bound the sum of positive changes of localized variational costs by one transport cost times a mass logarithm.
use_when: A one-point transport affects many scales but most large balls are locally concentrated.
kind: multiscale
field: Metric geometry and online algorithms
status: proved
checked: CHECKED by Codex for the capacity repair, shell telescoping and the inner-moment term
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026.pdf §6, local structure, positive slope and pilot drift
found: 2026-12-22
---

## Statement

PROVED · In a finite metric space let $\mu\ge\nu\ge0,\ \mu(Y)=k\ge1,\ \nu(Y)=1,\ x\in Y,\ e=\int d(x,y)d\nu(y)$. Use finitely many radii $r=r_0\tau^{-j}$ with $r_0>0,\tau\ge2$. Fix $0<\sigma\le1,\ R\ge256,\ L\ge0$. At each scale fix $0\le g\le1,\ r\,\mathrm{Lip}(g)\le L$. Write $[t]_0^1=\min(1,\max(0,t))$. At $v=d(s,p)/r$ set
$$
 b_s(p)=[2-v/\sigma]_0^1,\quad
 a_s(p)=\min\{v^2/\sigma^2,[2-v/R]_0^1\},\quad
 G_s(p)=[v/(10R)-1]_0^1 .
$$
Minimize over $z_s\ge0$ on sites separated on their positive support by at least $5\sigma r$, with $\sum_s(z_s-G_s(p))_+\le1$ at every point. Define
$$
 F_z(p)=(1+g(p))(1-\textstyle\sum z_sb_s(p))
       +256\sum z_s(1+g(s))a_s(p),\qquad
 V_r(\mu)=r\min_z\int F_z\,d\mu .
$$
Then $\sum_r[V_r(\mu-\nu+\delta_x)-V_r(\mu)]_+\le C_{\sigma,R,L}(1+\log(2k))e$.

## Why it works

PROVED · Use the old minimizer. Fix $0<\gamma\le\min(\sigma/64,1/(1+L))$. For $r\ge2e/\gamma$ the inner ball of radius $\gamma r$ has mass $M\ge1/2$. Write $h$ for mass out to $100Rr$ outside that ball divided by $M$, and $t$ for its inner mean distance divided by $r$. For $h\le1/4112$, deleting intermediate sites and comparing to a unit site at $x$ gives a unique positive site within $\sigma r/4$, weight $z\ge3/4$, $1-z\le512\gamma t/\sigma^2+514h$.

CHECKED · Move that site distance $wr$ to $x$. Reduce every other weight within $50Rr$ by $q=w/(10R)$, flooring at zero. Any increased capacity test gains at most $q$, and all its other contributors are within $40Rr$. Their decrease is at least the smaller of $q$ and their sum. The residual cost of this repair is at most $2q$ pointwise because the $b$ supports are disjoint. The inner quadratic gain is at least $256zM(w^2-5wt)/\sigma^2$ versus shell loss $O(Mhw)$. Thus $w=O(h+t)$, giving positive slope $O((h+t)/r)$ near $x$.

Sum capped shell ratios by comparing $\log(1+h)$ with the log inner-mass change over $\lceil\log_2(100R/\gamma)\rceil$ levels. In increasing radii the sum of inner moments costs at most $2\gamma\sum_i(M_i-M_{i-1})/M_i\le2\gamma(1+\log(2k))$ with $M_0=0$. Bad shells use the global Lipschitz bound. Small radii and $r\le8d(x,y)/\sigma$ use the range $0\le F_z\le514$ and geometric summation.

## Limits

CHECKED · Uniformity is in the number of scales and points. Constants depend strongly on the template. The old and new measures use the same $g$ at each scale. Shell mass alone misses an off-center inner atom. I did not verify the full partition edit and travel accounting.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Test a law of locations of a marked defect on a blocked torus. Fail if its total mass relative to one move grows like $D^4$, since the logarithm still diverges. No cutoff-uniform defect representation was found.
- Metric embedding with distortion controlled by local growth, ARGUED · The applicable feature is the simultaneous price of changing many scales at one location.
