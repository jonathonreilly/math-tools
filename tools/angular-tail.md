---
name: Angular momentum at vanishing field energy
does: Construct zero-charge electrovacuum exteriors whose distant tail changes the gravitational angular flux at order one.
use_when: An estimate identifies an asymptotic surface charge from decay and integrated energy alone.
kind: counterexample
field: Einstein–Maxwell initial data
status: proved
checked: Codex recomputed the momentum source, both angular integrals and limiting deficit by hand.
source: OpenAI math [260.05 §§2–5, seed identities and corrected flux](https://github.com/openai/math/blob/25d68c071b/preprints/Electromagnetic-tails-and-the-Kerr-Newman-Penrose-inequality-October-5-2026/paper.pdf) and [260.04 §2, asymptotic conditions](https://github.com/openai/math/blob/25d68c071b/preprints/The-Kerr-Newman-Penrose-Inequality-for-Axisymmetric-Electrovacuum-Exteriors-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** (260.05). Outside the Euclidean unit ball in dimension three use spherical coordinates and orientation $dr\wedge d\theta\wedge d\phi$. Fix a smooth cutoff $0\le\chi\le1$ equal to zero up to 1 and one from 2 on. For $s\in[0,1]$, $L$ sufficiently large depending only on $\chi$, put $a=s\chi(r/L),\ f=a\sin^2\theta,\ h=f\cos\theta$. Define
\[
 \iota_{\tilde E}dV=d(f\,d\phi),\quad \iota_{\tilde B}dV=d(h\,d\phi),\quad
 \sigma_{r\phi}=\sigma_{\phi r}=-a^2\sin^4\theta/r^2
\]
with Euclidean volume and all other components zero. Solve
\[
 -\Delta u=|\sigma|^2u^{-7}/8+(|\tilde E|^2+|\tilde B|^2)u^{-3}/4,
 \quad u_r(1)=-u(1)/2,\quad u(\infty)=1.
\]
There is a smooth solution $1+1/r\le u\le3$. Then $(g,K,E,B)=(u^4\delta,u^{-2}\sigma,u^{-6}\tilde E,u^{-6}\tilde B)$ is maximal electrovacuum with $\operatorname{div}_g K=2(E\times B)^\flat$, zero charges and linear momentum. The unit sphere is outermost marginally outer trapped and minimizes enclosing area $A$. Uniformly,
\[
 m=2+O(s^2/L),\quad A=64\pi+O(s^2/L^2),\quad
 J_g(r)=\frac1{8\pi}\int_{S_r}K(\nu,\partial_\phi)dA_g=-4a^2/15 .
\]
The additional flux $(4\pi)^{-1}\int_{S_r}h\,\iota_E dV_g$ exactly cancels $J_g(r)$.

## Why it works

**CHECKED** Write $h=f\cos\theta$. Then $f_r h_\theta-f_\theta h_r=-aa'\sin^5\theta$. Dividing by $r^2\sin\theta$ and doubling gives $r^{-2}\partial_r(r^2\sigma_{r\phi})$. The metric powers cancel in each flux. With $t=\cos\theta$, the coefficients are $-\int_{-1}^1(1-t^2)^2dt/4=-4/15$ and $\int_{-1}^1(t^2-t^4)dt=4/15$. For $s=1$ the deficit $m^2-A/(16\pi)-4\pi J_g(\infty)^2/A$ thus tends to $-1/225$.

**PROVED** The Newton potential $N$ of the right side (extended by zero) plus $r^{-1}N(x/r^2)$ enforces Robin data for $u-1-1/r$. The tail $O(s^2r^{-4})$ costs $O(s^2/L)$ in total and $O(s^2/L^2)$ in sup potential, making iteration contractive. Positivity of $(ru^2)'$ outside the sphere lets one pull back its area form radially with comass at most one.

## Limits

**CHECKED** The angular $r^{-2}$ terms at zero charge violate the Coulomb-leading hypothesis of 260.04. Also the total conserved flux here is zero. The example only defeats the broader bare-flux comparison. I did not audit elliptic regularity or the full horizon argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct application. A diagnostic for proposed tail estimates is to let the support recede while holding an integrated winding response fixed. An unweighted energy bound that tends to zero in such an example loses the response. Untested for Wilson data.
- **ARGUED** Penrose inequality with angular momentum beyond Coulomb asymptotics (2026-12-28) — Worked against the bare angular term. The corrected total survives this example.
