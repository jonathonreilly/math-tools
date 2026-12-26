---
name: Cubic correction and flow-calibrated boundary noise
does: Turn a two-branch information loss into a ray capacity criterion and recover information by choosing terminal noise from the flow.
use_when: A critical recursion has no loss on unary chains and its first mixed correction is cubic.
kind: local-to-global
field: Reconstruction on trees
status: proved
checked: CHECKED by Codex for the label change, moment cancellation and path summation. The cited two-posterior sign certificates remain unreplayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Capacity-Criterion-for-Four-State-Potts-Reconstruction-on-Trees-October-5-2026/four-state-capacity.pdf §3 label lemma, §4 local moments, §5.1–5.3 terminal noise and path sum | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Reconstruction-Threshold-for-the-Ferromagnetic-Four-State-Potts-Model-October-5-2026/four-state-potts.pdf §3 Proposition 3.2 for the required upper inequality
found: 2026-12-22
---

## Statement

PROVED with CITED input from the four-state threshold companion. Take a fixed known infinite rooted tree of maximum offspring $B<\infty$ and a uniform label in $[4]$ at the root. Conditional on parents, independent edges copy the label with probability $0<\lambda<1$ and otherwise redraw uniformly. Set $r=\lambda^2$. Expected total variation of the root posterior from uniform given level $n$ has positive limit iff there exists a nonnegative conserved flow $\theta$ from the root of positive mass to infinity satisfying
$$\sup_{\xi}\sum_{v\in \xi,\ v\ne\rho}(r^{-|v|}\theta_v)^2\le1.$$
Here $\theta_v$ is incoming flow, depth is $|v|$, and $\xi$ runs over infinite rays. This is positive nonlinear $L^3$ capacity.

The portable forward inequality is deterministic. If $0\le m_v\le3$, $b_w=rm_w$ at the children and
$$m_v\le S-cD,\quad S=\sum_w b_w,\quad D=\max_{w\ne w'} b_w b_{w'}(b_w+b_{w'}),$$
with empty maximum zero and $c>0$, choose $0<K\le c/B^3$, $\delta=K(1-r^2)/(1+9K)^3$. There is such a flow of mass $\sqrt{2\delta}(m_\rho+Km_\rho^3)$, possibly zero.

## Why it works

CHECKED. Each mixed triple in $S^3$ costs at most $D$. Thus $y=m+Km^3$ satisfies $y_v\le r\sum_w y_w(1-\delta y_w^2)$. Scale $z=\sqrt{2\delta}\,y$ to get $z_v\le\sum_w rz_w/\sqrt{1+z_w^2}$. Choose $d_{vw}\in[0,r/\sqrt{1+z_w^2}]$ making $z_v=\sum_w d_{vw}z_w$. With $\ell_\rho=1,\ell_w=\ell_v d_{vw}$ send $\ell_w z_w$ to $w$. Each squared cost is at most $g_v^2-g_w^2$ for $g_v=r^{-|v|}\ell_v$. This also pays for unary vertices. Use limiting $m=4E\|p-u\|^2$ and $c=1/1000$ from [posterior-cone](posterior-cone.md).

PROVED converse. Set $X_v=\epsilon r^{-|v|}\theta_v$, taking $\theta_\rho$ equal to total mass. At level $n$ observe through additional copy parameters $\sqrt{X_v/3}$. Then $m_v=X_v$ there and $m_v\le X_v$ above. In the three coordinates $x$ of the linked entry track $h=|E x_1x_2x_3|$. For independent symmetric marginal draws $x,y$, $s=x\cdot y$, $R_i=x_jy_k+x_ky_j$ with the other two indices, the combined $m$ is $E[|x+y+R|^2/(1+s)]$. CHECKED that $E|R|^2=2m_xm_y/3=2Es^2$. Expansion using $(1+s)^{-1}=1-s+s^2/(1+s)$ therefore cancels the mixed quadratic term. With the new child edge smoothed, $1+s\ge1-\lambda$, §4 gives
$$h_v\le\lambda^3\sum h_w+C_1 X_v^2,\qquad
0\le r\sum m_w-m_v\le C_1X_v(\lambda^3\sum h_w+X_v^2).$$
Unroll and sample a ray proportional to flow. At depths $i\le j$, $r^i\lambda^{3(j-i)}X_j=\lambda^{j-i}\epsilon\theta_j$. Hence by Cauchy–Schwarz at each lag the total deficit divided by $\epsilon\theta_\rho$ is at most
$$\max(C_1,C_1^2)(Q\epsilon^2+\sqrt Q\epsilon)/(1-\lambda),\qquad Q=1+(Br)^2.$$
The linear term pays for terminal $h$. Take one $0<\epsilon\le1$ making this at most $1/2$ at every depth. Removing the extra noise only improves information.

## Limits

The constant on propagated $h$ is exactly $\lambda^3$. Multiplying it by an arbitrary loss at each step can destroy summability. At $\lambda=1$ a single ray reconstructs with zero capacity. A general signed recursion lacks the required upper bound.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open as a test of a proposed hierarchy of annuli. Look for a normalized quadratic signal and a faster auxiliary moment with ratio bounded away from one per physical blocking step. Reject if conditional sibling dependence adds a linear error. At criticality this criterion detects persistence or its absence, without giving exponential decay. A full spectral conclusion still needs quantitative contraction.
