---
name: Lowest-degree test for a fourth-order obstruction
does: Exclude every inhomogeneous lift by checking a minimal graded family and one linear functional.
use_when: The next obstruction is quadratic in a choice of lower-order cohomology class.
kind: rigidity
field: Deformation theory
status: proved
checked: Codex checked the graded projection and expanded the two counterterm coefficients.
source: https://arxiv.org/pdf/2612.36115v1 pp. 18–21, Propositions 5.1–5.5
found: 2026-12-28
---

## Statement

PROVED in the chiral deformation problem. CHECKED abstract criterion over a characteristic-zero field. Suppose every admissible lift to third order has fourth-order obstruction class in a graded space $W$ of the form
$$O(u)=a+L(u)+\tfrac12 B(u,u),\qquad u\in V=\bigoplus_{r\ge-d}V_r,$$
where $d>0$, $a\in W_{-2d}$, $L$ is linear of degree $-d$, $B$ bilinear of degree zero, and extension requires $O=0$. If a functional on $W_{-2d}$ is nonzero on $O(v)$ for all $v\in V_{-d}$ then no lift extends. It suffices to work on representatives if the functional kills all boundaries.

## Why it works

For Maurer–Cartan coefficients $m_1,m_2,m_3$ of degree one in the Lie grading, fixing $m_1$ leaves differences $p,q$ in orders two and three with $\partial p=0$, $\partial q=-[m_1,p]$. The obstruction changes by $[m_1,q]+[m_2,p]+[p,p]/2$. Once well-defined on classes, the first two terms give the linear part. At internal weight $-2d$ only $u_{-d}$ can contribute.

CHECKED · For the paper's $d=4$ the lowest choices form a line. After taking scalar parts on the triple $(T,X,Y)$ the anomaly is $-\lambda^3$ throughout that line. The allowed boundary polynomial is $(\mu+\lambda/2)r(\lambda+\mu)-(\mu+5\lambda/2)r(\mu)$. Only $[\mu^2]r$ reaches total degree three, giving coefficients $(1/2,2)$ on $(\lambda^3,\lambda^2\mu)$. Thus first coefficient minus a quarter of the second vanishes on boundaries and gives $-1$ on the anomaly.

## Limits

PROVED by the paper for its $N\ge6$ example, including descent to cohomology and the lower-degree vanishing. I did not independently establish those inputs or the Wick expansion. Equal conformal weights in Remark 5.3 allow cancellation. A grading unbounded below can mix higher choices into the tested coefficient.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Potential diagnostic for the short-distance field comparison only. First list equal- and lower-weight operator mixings and ask whether their projected span already contains the mismatch. No identified obstruction class or infrared estimate. Untested.
