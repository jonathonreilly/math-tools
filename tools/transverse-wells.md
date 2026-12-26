---
name: Repeatable transverse corrugation with positive Hessian test
does: Increase the gradient integral on the reusable part of a cube while keeping at least one favorable transverse direction everywhere.
use_when: An envelope must support complex wave packets and a gain at one generation is lost on unprepared transition regions.
kind: construction
field: Geometric optics
status: proved
checked: Codex checked the radial error ratio, gain accounting and common exponent calculation. Uniform cutoff and preparation estimates were not fully audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Power-law-violations-of-Yaus-nodal-upper-bound-September-23-2026/paper.pdf §3, local corrugation and iteration, §4 for the phase test
found: 2026-12-22
---

## Statement

**PROVED.** In a four-dimensional coordinate patch with smooth metric $G$ of fixed ellipticity and $C^1$ bounds, let $p=\nabla_G h$, $H=\nabla_G^2h$, and
\[
 J_h(e)=H(e,e)+H(p,p)/(1+|p|^2)
\]
for unit $e\perp p$. A closed coordinate cube $P$ of side $\nu S$, $0<S\le1$, is prepared for smooth $h$ when $|p|>0$, $\|H\|\le C_p|p|/S$ and at each point some two-plane in $p^\perp$ has $J_h(e)\ge c_p|p|/S$ on every unit vector in it.

For $C_p$ sufficiently large and $c_p>0$ sufficiently small one can fix $\nu$ a sufficiently small reciprocal integer. With $\ell=\nu^2S$, there is a smooth $w$ supported inside $P$ such that $v=h+w$ satisfies
\[
 \alpha |p|\le|\nabla v|\le\beta |p|,\qquad \max_e J_v(e)\ge c|p|/S.
\]
A union $E$ of prepared subcubes for $v$ of side $\nu\ell$ at scale $\ell$ satisfies
$\int_E|\nabla v|\,dx\ge(1+\zeta)\int_P |p|\,dx$.
For every integer $j\ge0$, $\|D^jw\|_\infty\le C_j |p(x_P)|\ell^{1-j}$ at center slope $|p(x_P)|$. Constants $\alpha,c,\zeta>0$, $\beta\ge1$ and $C_j$ are independent of the parent and scale. The gain and scale ratio are fixed independently of $j$.

## Why it works

**PROVED.** Freeze a frame along the center gradient. In the other three coordinates pack disjoint balls in a periodic unit cell. In each ball of radius $R$ use the well $-\int_r^R F(q/R)dq$, with smooth $F$ positive inside, equal to its argument near zero and flat at one. Add the periodic pattern at scale $\ell$ times small amplitude $a$, $\ell$, center slope and a parent cutoff. The two tangential Hessian eigenvalues are $f/r$, where $f=F(r/R)$. The negative part of the radial term is suppressed by the squared transverse slope.

**CHECKED.** The ratio $f^2|f'|/(f/r)=vF(v)|F'(v)|$ with $v=r/R$ is independent of ball size. Choose amplitude before packing. The mean multiplier $3\int_0^1 v^2\sqrt{1+a^2F(v)^2}\,dv>1$ leaves slack to discard thin shells, uncovered volume and the cutoff. On the cores two good directions return. Where the new Hessian is weak, rotate the old two-plane and impose the extra tangency constraint, retaining one direction.

For $m$ generations, surviving mass grows by $(1+\zeta)^m$. The derivative costs are bounded by $C_j C^{(j+1)m}$ for some common $C>1$ by summing the per-generation bounds and using $\beta^m$. Thus $m=\lfloor c_0\log k\rfloor$ yields power gain $c_0\log(1+\zeta)$ for fixed $c_0>0$, independently of later finite approximation orders.

## Limits

**ARGUED.** A gain on all children would be insufficient if the reusable part lost mass. Three transverse variables are used to regenerate two favorable directions. Passing to eigenfunctions still requires localization, jet control, exact repair and persistence.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** This changes the envelope freely. A proposed gauge version must first preserve the exact integral and positivity while introducing the oscillation.
- **ARGUED · Power excess for Yau’s upper bound in dimensions three and four (2026-12-22), open within this batch.** Test for a reusable two-direction gain directly on the lower-dimensional metric, without spending a dimension on a density. The companion proves only unbounded ratios there.
