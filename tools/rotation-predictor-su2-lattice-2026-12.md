---
name: Maximal correlation by rotating one projection
does: Bounds nonlinear prediction between two face traces and the probability of almost perfect prediction.
use_when: The two observations are projections of the same tilted quaternion and another unfrozen link can rotate one axis.
kind: bound
field: Probability and lattice gauge theory
status: proved
checked: Codex read the entire source and derived the six-staple and 4D probability estimates by hand. Lean checks some integer costs only.
source: https://doi.org/10.5281/zenodo.25690991 Proposition 4.1 and §6, with https://doi.org/10.5281/zenodo.25549767 Lemmas 1–2
found: 2027-01-01
---

## Statement

PROVED in Proposition 4.1. Under Haar on $S^3$ tilted by $e^{h\cdot U}$, take unit $a,b$, $X=a\cdot U,\ Y=b\cdot U$, $c=a\cdot b,\ s^2=1-c^2>0$. Write $A=h\cdot a,\ H=|h-Aa|$. For maximal correlation over arbitrary nonconstant square-integrable scalar functions,
\[
 R=(1-\rho^2)^{-1}\le (69+4H)/s^2 .
\]
For $h=\beta\sum_{j=1}^m a_j$, unit axes starting with $a,b$, $\beta\ge1$, $B=1+m\beta-A$, the source gives $R\le122000 B^3/(\beta s^2)$ when $m=4$.

CHECKED here with $m=6$ and constant $184338$. In the untwisted periodic four-dimensional SU(2) Wilson measure with integer sides at least four and any $\beta\ge0$, choose two distinct faces incident on a prescribed link. Given all other links their half traces are $X,Y$. For $0<u\le1$,
\[
 c_0 u^{3/2}\le P(1-\rho^2\le u)\le C_0 u^{3/2}
\]
for absolute positive constants. Thus $E R^p$ is uniformly bounded for $0<p<3/2$ and infinite for $p\ge3/2$. The source proves this law in three dimensions for even sides at least four under periodic or partition-weighted twist sampling.

## Why it works

CHECKED. Take $e=(a-cb)/s$, unit $z\perp a,b,h$, $\xi=e\cdot U,\ \zeta=z\cdot U$. The rotation $\Theta\xi=\zeta,\ \Theta\zeta=-\xi$ fixes $Y$. At $X=x$ let $r^2=1-x^2,\ t=Hr$, $m_2=E(\zeta^2\mid X)$. Put $p=e^{-V}$ for the marginal density, proportional to $e^{Ax}r\sinh(t)/t$. For smooth compactly supported centered $f$ of unit norm take $p\phi=\int_{-1}^x pf$. Direct parts integration gives
\[
 E[(\phi')^2+V''\phi^2]=1,\quad E[(V'\phi)^2]\le4,\quad
 V'=-A+xt\coth(t)/r^2,\quad V''\ge\max(1,t)/r^4 .
\]
On the residual sphere the tilt coordinate $T$ has density proportional to $e^{tT}$ on $[-1,1]$. Put $b_0=E(1-T^2)/2$. Integrating the derivative of $T(1-T^2)e^{tT}$ gives $b_0\ge1/(3+t)$. Averaging the transverse azimuth and integrating derivatives of $(1-T^2)^j e^{tT}$ for $j=1,2$ gives $m_2=r^2 b_0$ and $E(\zeta^4\mid X)=3r^4(b_0^2+b_0'/t)\le3m_2^2$, since the absolute coordinate increases stochastically with tilt. Use limits at zero.

The weighted divergence
\[
 D=e^{-h\cdot U}\Theta(e^{h\cdot U}\zeta\phi(X)/(s m_2))
\]
has conditional means zero given $Y$ and $f$ given $X$ by testing and integrating by parts. Thus the prediction error in norm is at least $1/\|D\|_2$. With $J=\zeta^2/m_2$, expanding gives $D=Jf+\phi(E[\xi\mid X]J-\xi)/(s m_2)$. The bracket has conditional norm at most $\sqrt{3E[\xi^2\mid X]}$ by centering both terms. Split the squared norm of $D-f$ with coefficients $4,4/3$ to get
\[
 ED^2\le9+4s^{-2}E[\xi^2\phi^2/m_2^2].
\]
Using $|\xi|\le1$ and $(3+t)^2/\max(1,t)\le15+H$ gives the first bound. Smooth centered tests are dense.

For six staples $\beta s^2\le2B,\ H^2\le10\beta B$ by the other five axes. If $A<2\beta$, use $B>4\beta,\ H\le5\beta$. Otherwise $|\xi|\le s+r$. Set $\tau=\beta r^2$. Then
\[
 \frac{s^2+r^2}{m_2^2(V''+V'^2)}
 \le \frac{(2B+\tau)(3+\sqrt{10B\tau})^2}
 {\beta[1+(Ar^2-xt\coth t)^2]}
 \le4608 B^3/\beta .
\]
Below $16B$ bound the numerator by $18B(16B)^2$. Above it use $t\coth t\le1+t\le\tau$, numerator at most $32B\tau^2$, and $Ar^2\ge2\tau$. The cost is at most $(18+8\cdot5\cdot4608)B^3/(\beta s^2)$.

For the probability statement, [plaquette moments](plaquette-moments-b26-su2-lattice-2026-12.md) give bounded moments of $B$ since $1-a\cdot a_j\le2(d_1+d_j)$ for the actual deficits. At $\beta\ge1$ put $w=\beta s^2$. On $w\ge1/4$ Markov with moment $9/2$ of $B$ suffices. Condition on all except the opposite edge $v$ of face two, **now including the original edge**. Only $b$ changes, $c=u_0\cdot v$ for fixed unit $u_0$, the tilt is $k=\beta\sum_{j=1}^6 q_j$. On $D_\sigma=\{|v-\sigma u_0|\le1/\sqrt\beta\}$, $B$ varies from its pole value $B_\sigma$ by at most $1/2$. At $w<1/4$ and $\sigma=\operatorname{sign}c$ the density is at most $C\beta^{3/2}P(D_\sigma\mid{\rm rest})$. Indeed the ball of radius $1/(4\sqrt\beta)$ around $v$ lies inside the cap, and Jensen at its Haar barycenter costs at most $e^{6/32}$. The event needs $w\le184338u(3B_\sigma/2)^3$, of Haar volume at most $C(u B_\sigma^3/\beta)^{3/2}$. Keep the cap probability when averaging to recover $E B^{9/2}$.

For the reverse bound, the single-link covariance lies between $c_1(1+|h|)^{-2}I$ and $C_1(1+|h|)^{-1}I$. This follows by scaling the axial deficit by $|h|$ for $|h|\ge1$, giving density proportional to $e^{-y}\sqrt{y(2-y/|h|)}$. Two separated fixed subintervals inside $(0,1)$ have positive mass uniformly and transverse variances follow by symmetry. Use compact comparison for smaller tilts. Linear prediction gives $1-\rho^2\le C\beta(1-c)$ for $\beta\ge1$. The rest-measurable $M=\beta\sum(1-u_0\cdot q_j)$ has bounded expectation by comparison through $v$ and the deficit means. With probability at least half $M$ is bounded by a fixed constant. There the cap $\beta(1-c)\le\eta u$ for small fixed $\eta$ has density at least $c_2\beta^{3/2}$, since $6\beta-k\cdot v\le2M+12\beta(1-c)$ and the normalizer is at most $C e^{6\beta}\beta^{-3/2}$. Cap volume gives the required lower bound. For bounded couplings use Haar comparison at both links directly.

## Limits

For a bounded coupling interval the power law survives arbitrary fixed walls if both used links remain live. The unrestricted coupling argument needs the deficit moments. Parallel axes give no loss. Full matrices determine each other. On the circle choose harmonics with multiples of the angle difference approaching zero modulo $2\pi$. Under a bounded positive tilt their variances stay bounded below and their difference tends uniformly to zero.

## Tried on

- Wilson slab (2027-01-01), CHECKED. Scalar traces have an integrable inverse loss, unlike circle projections. A shared exterior function need not suffer any loss. A decomposition that can propagate this scalar estimate to the slab average is open.
