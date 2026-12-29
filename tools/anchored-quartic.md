---
name: Separable majorants for squared bilinear terms
does: Bound a nonconvex Taylor remainder globally by convex blockwise quadratics and quartics.
use_when: The two update blocks interact through a dot product which is squared in the objective.
kind: bound
field: Nonconvex optimization
status: proved
checked: CHECKED by Codex by expanding the residual and by a commuting SU(2) test
source: https://arxiv.org/pdf/2612.40860 Prop. 4.1, (4.3)–(4.5) and App. A.6
found: 2026-12-26
---

## Statement

PROVED. For $F(u,v)=\langle u,v\rangle^2$ on a real Euclidean space and increments $(s,t)$ let $R=F(u+s,v+t)-F(u,v)-DF(u,v)[s,t]$. For any positive $\alpha,\rho,\eta,\theta$ and $\kappa=(1+1/\alpha)/2$,
$$\begin{aligned}
R\le{}&(1+\alpha)((1+\rho)\langle v,s\rangle^2+(1+1/\rho)\langle u,t\rangle^2)\\
&+\eta\|v\|^2\|s\|^2+\eta^{-1}\|u\|^2\|t\|^2\\
&+\kappa(\theta^2\|s\|^4+\theta^{-2}\|t\|^4).
\end{aligned}$$
Sum over any finite family after applying separate linear maps to the two anchor-increment pairs. Each majorant and its gradient vanish at zero increments.

## Why it works

CHECKED. Write $a=\langle u,v\rangle$, $m=\langle v,s\rangle+\langle u,t\rangle$, $n=\langle s,t\rangle$. Exactly $R=(m+n)^2+2an$. Split the square with parameter $\alpha$, then $m^2$ with $\rho$. Bound $2an$ by pairing $\|v\|\|s\|$ against $\|u\|\|t\|$, and $n^2$ by splitting the product of squared norms.

## Limits

ARGUED. Only upper control at the anchor is asserted. The bound misses cancellations for aligned variables. I did not check the full iterative convergence theorem.

## Tried on

- Yang–Mills (2026-12-26) CHECKED · For unit quaternions $U,V$ with vector parts $u,v$, $1-\frac12\mathrm{tr}(UVU^{-1}V^{-1})=2|u\times v|^2$ since $|UV-VU|^2=4|u\times v|^2$. Apply the estimate to the three squared minors. Failed as a two-sided comparison. At the identity anchor, parallel nonzero increments with two nonzero components give zero action but strictly positive quartic majorant. The error in the exponent grows with coupling at fixed increments.
