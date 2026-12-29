---
name: Shift factors for marked wall contacts
does: Convert marked contacts into an ordinary reflection kernel evaluated at shifted endpoints.
use_when: One reflected boundary acquires a contact weight and its shifts have a short orbit under the other reflections.
kind: counting
field: Lattice walks
status: proved
checked: CHECKED by Codex (pairing the shift indices, checking the initial support and accounting for the one-step overshoot). No replay of the reported Lean proof.
source: https://hexagonmath.org/2612.07491v1 §§2–3, reflection theorem, boundary lemma and axis specialization
found: 2026-12-27
---

## Statement

PROVED. Start at $(0,0)$ in $0\le y\le x$. Take $n$ pairs $(e,0),(0,-f)$ or $(e,-f)$ with $e,f$ positive coordinate unit vectors. Stay in the chamber also at the intermediate times. Choose $m$ of the nonzero steps **ending** on $x=y$ to mark. A path with $r$ such steps has multiplicity $\binom rm$. Write $w_n$ for the unmarked counts.

Use $c(i,j)=[X^iY^j]\left(2+X+Y+X^{-1}+Y^{-1}+X/Y+Y/X\right)^n$. Form $h_n(x,y)$ by adding $c$ at $(x,y)$ plus each of these offsets, alternating signs beginning with plus,
$$
(0,0),(1,-1),(3,-2),(4,-2),(5,-1),(5,0),
(4,2),(3,3),(1,4),(0,4),(-1,3),(-1,2).
$$
At any admissible endpoint the marked count is
$$H_m(x,y)=\sum_{\alpha+\beta+\gamma=m} h_n(x+\alpha+\gamma,y-\alpha+\beta)$$
over nonnegative integers. In particular
$$
H_j(i,0)=\sum_{b=0}^{\min(i,j)}w_n(i+j-b,b)=H_i(j,0).
$$

## Why it works

PROVED. For translations $\tau_d h(p)=h(p+d)$ the series in the mark variable $v$ is $\prod_{d}(1-v\tau_d)^{-1}h_n$, using $(1,-1),(0,1),(1,0)$. Every shift commutes with the interior walk recursion. The image sum changes sign under $(x,y)\mapsto(y-1,x+1)$ and $(x,y)\mapsto(x+y+1,-y-2)$ by coefficient symmetry.

CHECKED. On $y=-1$ the second reflection exchanges $\alpha,\beta$, giving zero. Subtract $H_{m-1}(x+1,y-1)$ with $H_{-1}=0$. The remainder has $\alpha=0$ and changes sign under the first reflection by exchanging $\beta,\gamma$. Thus
$$
H_m(x,x+1)=H_{m-1}(x+1,x),\qquad
H_m(x-1,x+1)+H_m(x,x)=H_{m-1}(x+1,x-1)+H_{m-1}(x,x).
$$
One below the diagonal, the forbidden predecessor term now counts the extra choice to mark the contact in $(e_2,-e_2)$. On the diagonal these two identities supply all four extra marked terms. Farther away no marks arise in the last pair. At $n=0$ all shifted points satisfy $u\ge0,u+v'\ge0$ in coordinates $(u,v')$, where only the origin survives the image sum. On the axis the subtracted term vanishes, and $b\leftrightarrow i+j+1-b$ cancels the excess $i<b\le j$.

## Limits

ARGUED. The translation orbit has to satisfy both wall identities and the initial data. A different rule for pauses or marks can break the first layer even with the same endpoint polynomial. The product is formal, so no analytic convergence is needed.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct application seen. Character labels may have Weyl walls, but the multi-plaquette recoupling coefficients do not give this translation-invariant interior recurrence.
- Weighted quadrant walks (2026-12-27). ARGUED, untested. For a new model compare the one- and two-layer recurrences with the proposed shifted image sum before seeking a closed form.
