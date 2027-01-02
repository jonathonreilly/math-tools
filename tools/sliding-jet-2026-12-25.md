---
name: Sliding the starting point of a flow onto a slice
does: Turn directional vanishing on a component into a lower bound on isolated intersection length.
use_when: A transverse slice destroys the flow used in a multiplicity estimate.
kind: algebraic
field: Diophantine approximation
status: proved
checked: CHECKED the one-parameter argument, multivariate jet extension and pointwise counterexample (assistant)
source: https://mathpreprints.org/VSTTS.QSFKK/v2.pdf Proposition 3.2, Claim 2, pp. 9–10 · Prior library source at https://hexagonmath.org/2612.08081v1 §3 Proposition 3.2 Claim 2 pp. 9–10
found: 2026-12-26
---

## Statement

PROVED for the flow $(y,u,X)\mapsto(y,u+t,Xe^t)$. CHECKED local analytic form. In a complex manifold let $W$ and $S$ be smooth near $p$, with complementary tangent spaces there. Let $V$ be a holomorphic vector field with $V(p)\notin T_pW$. Suppose holomorphic $f_j$ satisfy $V^q f_j|_W=0$ near $p$ for $0\le q\le m$. Then $\mathcal O_{S,p}/(f_j|_S)$ surjects onto $\mathbb C[t]/(t^{m+1})$. If the point is isolated its intersection length is at least $m+1$.

CHECKED extension. Let $V_1,\ldots,V_s$ have independent images in the quotient by $T_pW$. Suppose every ordered derivative $V_1^{a_1}\cdots V_s^{a_s}f_j$ of total order at most $m$ vanishes on $W$ near $p$. The slice algebra surjects onto $\mathbb C[t_1,\ldots,t_s]/(t_1,\ldots,t_s)^{m+1}$, hence has length at least $\binom{m+s}{s}$ when finite.

## Why it works

Let $\psi$ define $S$ by independent equations and $\phi_t$ be the local flow. Solve $\psi(\phi_t(q(t)))=0$ on $W$ with $q(0)=p$. The implicit function theorem applies since $d\psi|_{T_pW}$ is invertible. Taylor-expand with the starting point held fixed, then substitute $q(t)$. All terms through order $m$ vanish. The arc in $S$ has velocity $V(p)+q'(0)\ne0$. A coordinate vanishing at $p$ thus pulls back to $at+O(t^2)$ with $a\ne0$. Its powers have triangular, invertible jets through degree $m$.

CHECKED. Apply the flows in order $1,\ldots,s$. Pullback acts by the ordered product of the exponential operators, giving precisely the derivatives assumed above. Solve the same implicit equations for $q(t_1,\ldots,t_s)$. The resulting velocities differ from the $V_i(p)$ by tangents to $W$, so some $s$ coordinates on $S$ have invertible derivative in the parameters. The inverse function theorem gives every jet. Commutation of the fields is unnecessary.

## Limits

If $V$ is tangent, a reduced equation cutting out $W$ may have all directional derivatives zero there but give slice length one. The source combines the local argument with saturated section selection, translated zero loci and a product-formula comparison. I did not check its global constants or full logarithm bound.

CHECKED. At the single point alone the hypothesis fails to suffice. In coordinates $(x,y)$ take $W=\{y=0\}$, $D=\partial_y$, $S=\{x=y\}$, $P=x$. All pure flow derivatives vanish at zero but length is one.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Gauge orbits are tangent to invariant level sets, so those derivatives do not supply the required transverse jet.
