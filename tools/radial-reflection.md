---
name: Line reflection from two noncommuting radial projections
does: Obtain a rank-one sign symmetry of a Banach norm from two incompatible decompositions.
use_when: The norm is radial in each projected space at fixed kernel coordinate.
kind: rigidity
field: Banach space geometry
status: proved
checked: Codex checked the two lifts, the density perturbation and the connected sphere step.
source: Hexagon 2612.05910v1 [§3, Lemmas 3.1–3.3 and Proposition 3.4, pp. 3–4](https://hexagonmath.org/pdf/2612.05910v1#page=3)
found: 2026-12-22
---

## Statement

PROVED. Let $Y$ be real uniformly convex and uniformly smooth. For each of two bounded projections $L=P,Q$ require $\|z+u\|=\|z+u'\|$ whenever $z\in\ker L$, $u,u'\in\mathrm{ran}\,L$ and $\|u\|=\|u'\|$. If $PQ\ne QP$ and $\dim E\ge3$, $E=\mathrm{ran}\,P$, then some $0\ne v\in E$ makes the following map an isometric involution on $Y$.
$$y\longmapsto y-2\,J(v)(Py)v/\|v\|^2,\qquad J=D(\|\cdot\|^2/2).$$

## Why it works

Set $F=\mathrm{ran}\,Q$, $H=E\cap F$, $C=I_E-PQ|_E$. Radiality gives $J(z+u)=b(z,r)+a(z,r)J(u)$, $r=\|u\|$, $b|_{\mathrm{ran}\,L}=0$, $a>0$ even in $z$. Lemma 3.2 gives $H+CE$ dense and some $q\in F$ with $x_0=Pq\notin H$. CHECKED. Then $v=Cx_0$ is simultaneously $Pz$ for $z=(I-Q)x_0$ and $Pp$ for $p=q-Qx_0\in F$.

For $d\in E\cap\ker J(v)$ evaluate the $Q$ decomposition at $z+sp,z\pm h$, $h\in H$, $s=\|h\|/\|p\|$. The first comparison with $P$ kills $b(d)$ and the others give equal norms and equal derivatives along $d$ for $h\pm p$. Repeat with kernel part $(I-Q)x$ and project by $P$. The derivatives at $Cx+h\pm v$ vanish together, even though their positive factors may differ. Rescaling and shifting the midpoint extends vanishing along $v$ on $H+CE$. For nonzero $y\in E\cap\ker J(v)$ approximate by $y_n$ there and replace a tangent $d$ by $d-J(y_n)d\, y/(J(y_n)y)$. Thus $\|y+tv\|$ is constant along each sphere in the hyperplane, which is path connected by normalized segments. Compare $y$ and $-y$ and extend by the identity on $\ker P$.

## Limits

Dimension two leaves a disconnected hyperplane sphere. Ordinary contractive projections need not satisfy the radial assumption. I did not verify the full nonseparable ultrapower reduction.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no use in an already Hilbertian transfer space. Reflections alone do not control eigenvalues.
- **Mazur's rotation problem (2026-12-22)** A transitive space with these projections would carry a reflection in every direction. The unresolved input for this approach is obtaining radiality without Kalton's property (M).
