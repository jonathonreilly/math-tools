---
name: Asynchronous product supermartingale for radius hits
does: Bounds simultaneous success at many targets without imposing an order of visits or survival after each hit.
use_when: Each local martingale degenerates at a terminal angle and different targets have different clocks.
kind: bound
field: Schramm–Loewner evolution
status: proved
checked: Codex checked the pair-potential derivative, drift absorption exponents and endpoint jumps by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exact-Hausdorff-gauge-for-SLE-September-25-2026/An-exact-Hausdorff-gauge-for-SLE-September-25-2026.pdf §§2–3, multipoint radius estimate and regularized factors
found: 2026-12-22
---

## Statement

**PROVED** directly, also obtainable from **CITED** Rezaei–Zhan estimates. Let $0<\kappa<8$, $a=2/\kappa$, $\alpha=1-\kappa/8$. Map chordal SLE from $0$ to $\infty$ in the upper half-plane conformally to a simply connected proper plane domain $D$, with the induced marked ends. For distinct interior points $x_i$, $1\le i\le m$, take $0<b_i\le R_D(x_i)$ with $b_i\le |x_i-x_j|$ whenever $j\ne i$, and $0<e_i\le b_i$. Here $R$ is the full conformal radius, the derivative modulus of a disk map at zero sending zero to the point. Then
\[
 P(\text{each point reaches radius }e_i\text{ while still in the target component})
 \le C_{m,a}\prod_i(e_i/b_i)^\alpha.
\]
A completed point may subsequently be swallowed.

## Why it works

**CHECKED.** Use the time convention $\partial_t g=a/(g-B_t)$ with standard Brownian driver. For a live point let $Z$ be its centered half-plane image, $\theta=\arg Z$, $V=\operatorname{Im}Z/|Z|^2$. Between radii $b_i,e_i$ use $du_i=V_i^2dt$, $U_i=\log(b_i/e_i)/(2a)$. In a pair the common Brownian motion drops out of
$L_{ij}=\log|(Z_i-\overline Z_j)/(Z_i-Z_j)|$, giving $-L_{ij}'=2aV_iV_j$. Koebe growth and separation give $0\le L_{ij}\le e^{-a\max(u_i,u_j)}$ while both are active. Thus $\int e^{c(u_i+u_j)}V_iV_j\,dt\le e^{2c}/[2a(1-e^{2c-a})]$ there for $2c<a$.

Set $p=4a-1$, $q=\min(1,p)/2$, $\eta=(1-q)/(2-q)$, $M=(1+\eta)/(1-2\eta)$, $\beta=\min(1,a/(4M))$. Use the factor $e^{pu/2}f/3$ with $f=\sin^p\theta+\delta(1+\sin^q\theta)$ and $\delta=e^{-\beta\min(u,U-u)}$. It starts below one and can be decreased to $e^{pU/2}/3$ and frozen at completion. The angular generator $\partial_{\theta\theta}/2+(1-2a)\cot\theta\,\partial_\theta$ gives normalized drift at most $C\delta-c_0D$ per clock unit, $D=\delta\sin^{q-2}\theta/f$, $c_0>0$. Two coefficients in the product cost at most a small share of both negative drifts plus $C_m(\delta_i\delta_j)^{-M}V_iV_j$ by Young with weights $\eta,\eta,1-2\eta$. The preceding integral and $\int\delta\,du\le2/\beta$ bound the total discount. Stop all unfinished points before singularities, then exhaust. The terminal exponent is $p/(4a)=\alpha$.

## Limits

Constants depend on the number of points. This alone is insufficient for sharp large-deviation exponents. I did not check the full construction of the common trace measure or the restart theorem in §4.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · untested.** In a filtration revealing blocks, look for a nonnegative pair potential whose decrease pays joint score terms only during simultaneous activity. Test its integrated cost as the number of pairs grows. A constant per pair leaves an extensive error, and planar conformal geometry is unavailable.
