---
name: Control signed endpoint differences by the largest drop
does: Turns an oriented sector estimate into two one-dimensional inequalities and then a per-site bound.
use_when: A perpendicular may miss its edge so one putative positive contribution is subtracted.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by Codex · the exact largest-drop criterion, a counterexample to using one bound, and the incidence sign.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triangular-minimality-for-planar-Coulomb-renormalized-energy-September-23-2026/paper.pdf §4, signed endpoint parameters and sector assembly, §§5 and 7, primitive and negative part
found: 2026-12-22
---

## Statement

**PROVED.** Let $d\ge d_0>0$, $G_d$ even and locally integrable, $g_d(x)=\int_0^x G_d(s)\,ds$, $K<0$. If $2g_d(x)\ge K$ for $x\ge0$ and $\int_0^\infty(G_d)_-\le-K$ for every $d$, then
$$g_d(d\tan\alpha)+g_d(d\tan\beta)\ge K$$
whenever $|\alpha|,|\beta|<\pi/2$ and $\alpha+\beta>0$.

If this sum equals $J(S)-\lambda A(S)-\mu(\alpha+\beta)$ for a sector with area $A(S)$, then $\sum J(S)\ge N(6K+\lambda+2\pi\mu)$ for at most $6N$ sectors totaling area $N$ and angle $2\pi N$. For a torus Voronoi tiling this count follows from $V-E+N=0$ and $3V\le2E$, counting incidences with multiplicity.

## Why it works

**CHECKED, sharper form.** The first assumption and
$$\sup_{0\le u<v}\bigl(g_d(u)-g_d(v)\bigr)\le-K$$
are jointly **necessary and sufficient** for the angular inequality for each $d$. Equal positive angles give the first test. Angles $-\arctan(u/d)$ and $\arctan(v/d)$ give the second by oddness. Conversely split according to whether either endpoint is negative. Total negative variation bounds the largest drop but may pay many times for repeated oscillations. An example with $K=-1$ is an even extension of $G=2$ on $(0,1)$, $-2$ on $(1,2)$ and zero farther out. Its primitive stays nonnegative on the positive axis, yet $g(2)-g(1)=-2$. Finally $K<0$ gives the required direction when replacing the number of sectors by its upper bound.

**PROVED.** In the paper put $s=d\tan\varphi$, $t^2=d^2+s^2$. If the sector score per angle is $f_0(t)-\tan^2\varphi\, e(t)$, use $G_d(s)=d(f_0(t)-\lambda t^2/2-\mu)/t^2-s^2 e(t)/(dt^2)$. Choose $\lambda,\mu$ by stationarity of $g_d(x)$ at the regular sector and $K$ by twice that value. A Hessian check handles the equality neighborhood. The negative-part bound requires the entire interval, including that neighborhood.

## Limits

**ARGUED.** For interval verification one may scan the running maximum of the primitive with upper enclosures and subtract lower enclosures, paying interpolation error between nodes. A bare sampled scan cannot prove the claim. I did not re-evaluate the paper's interval grid.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. A ratio across scales has the right difference form but no established scalar primitive with a scale-uniform bound on its drop.
- ARGUED (2026-12-22) · Untested. Other Voronoi-based crystallization comparisons with obtuse cells. Test the largest drop before discarding a candidate calibration.
