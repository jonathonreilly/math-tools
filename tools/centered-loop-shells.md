---
name: Removing neutral small loops by centered ratio mixing
does: Prove uniform convergence of a product of weak loop weights without summing their absolute first-order errors.
use_when: The mean charge cancels only globally and many small loops meet a curved support.
kind: multiscale
field: Planar probability
status: conditional
checked: Centered mixing step, dyadic exponents and quadratic remainder by hand (Codex)
source: https://hexagonmath.org/2612.08043v1 §2, Proposition 2.1 and Lemmas 2.2–2.5, pp. 6–9
found: 2026-12-26
---

## Statement

PROVED given inputs. CHECKED sufficient form. In a mesh-indexed planar loop law take $\varphi=\sum_{i=1}^k s_i\mu_i$, where $\mu_i$ is uniform on a fixed circle of radius $r_i>0$ and $\sum s_i=0$. Write $t_\ell=\varphi(\mathrm{int}\,\ell)$ using nonzero winding. Suppose finitely many relevant loops per mesh, and for each small cutoff $\eta$ the expected count of loops of diameter $<\eta$ enclosing a point is a constant common to almost every point on all circles. Assume uniformly in the mesh for small dyadic diameter bands $[\sigma/2,\sigma)$ the following.

* Loops of the band enclosing points of an arc of length $\le\sigma$ can be counted there from data within $C\sigma$ of its midpoint. A bound on the number of such loops has uniformly bounded exponential moments of every fixed order.
* For a local event in a disk of radius $r$ and an exterior event beyond radius $R\ge C r$, the absolute covariance of the indicators is at most $C(r/R)^\gamma$ times the product of their probabilities, $\gamma>0$.

Then for fixed real $\lambda$ with $|\lambda|<\pi/2$,
\[
 \prod_{\mathrm{diam}\,\ell<\eta}\frac{\cos(\lambda+t_\ell)}{\cos\lambda}
 \longrightarrow 1
\]
in every finite $L^p$, $p\ge1$, uniformly in the mesh.

## Why it works

CHECKED. On a circle of radius $r$ put $Z_\sigma=\sum_{\rm band}\mu(\mathrm{int}\,\ell)$. Split into arcs of comparable length $\sigma$, group every $m=\lceil\sqrt{r/\sigma}\rceil$-th arc and put wraparound leftovers in singleton classes. For a local exponential $F$ and a separated product $G$, center before applying ratio mixing to the two signs of $F-\mathbb EF$. The error is bounded by $O(m^{-\gamma})\mathbb E|F-\mathbb EF|\,\mathbb EG$. The centered exponential on an arc at argument $O(mw)$ has mean $1+O(t^2)$ and absolute deviation $O(t)$ for $t=|w|m\sigma/r\le c$. Hölder across classes gives
\[
 \log\mathbb E e^{w(Z_\sigma-\mathbb E Z_\sigma)}
 \lesssim w^2\sqrt{\sigma/r}+|w|(\sigma/r)^{\gamma/2}.
\]
Sum over $\sigma=\eta 2^{-j}$ by Hölder with reciprocal exponents proportional to $(\sigma/r)^{1/4}$. The linear means cancel exactly by neutrality. Each loop covers a fraction at most $\sigma/(4r)$ by the chord bound. Thus the sum of squared masses is at most $\sum_\sigma \sigma Z_\sigma/(4r)$ with total coefficient $\eta/(2r)$. Jensen and the exponential moments make the Taylor remainder of the log product vanish, with uniform exponential integrability.

## Limits

CITED mixing and loop estimates in the FK application. I did not verify those inputs. This step precedes any CLE limit. Both continuum results in the paper depend on convergence inputs whose proof the paper reports as disputed. Point charges lack the arc gain.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist for testing cancellation of short contributions in a matched difference of torus free energies. Check an actual decomposition with equal one-loop means and a summable remainder first. Ratio mixing for all Wilson exteriors would be a major new assumption. No such estimate established.
