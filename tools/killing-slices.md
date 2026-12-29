---
name: Minimal slices from a constant Ricci eigenvalue of a Killing field
does: Produces a global distance coordinate with trace-free slice curvature and a distinguished zero principal curvature.
use_when: A unit isometry generator in dimension four has constant nonzero Ricci eigenvalue.
kind: rigidity
field: Riemannian geometry
status: proved
checked: CHECKED by Codex by a differential-form derivation of the closed and coclosed normal, independent of the moving-frame proof.
source: https://arxiv.org/pdf/2612.41231v1 §3 Lemmas 3.5–3.6 and Theorem 3.7, pp. 17–20
found: 2026-12-26
---

## Statement

**PROVED.** On a complete simply connected Riemannian four-manifold suppose $K$ is a unit Killing field and $\operatorname{Ric}^{\sharp}K=\rho K$ for a nonzero constant $\rho$. Then $M$ admits global coordinates $\mathbb R\times\Sigma$ with metric $dr^2+g_r$. The slices are minimal, $K$ is tangent and Killing on each, and their shape operator $S=\nabla_{\cdot}\nabla r$ annihilates $K$. If additionally $\operatorname{Ric}=\lambda g+c K^\flat\otimes K^\flat$ for constants $\lambda,c$, then $\lambda\le0$ and the slice eigenvalues are $0,\pm\sqrt{-\lambda/2}$.

## Why it works

**CHECKED.** Choose an orientation, $\alpha=K^\flat$, $F=d\alpha$. The Killing equation gives $\iota_K F=0$, $\delta F=2\rho\alpha$ by the Killing and Weitzenböck identities, and $|\nabla K|^2=\rho$ by constant length. Thus $|F|^2=2\rho>0$ with the usual form norm. In the three-plane perpendicular to $K$, $F$ has rank two. The unit form $\beta=*(\alpha\wedge F)/|F|$ is dual to the other kernel direction $V$. Up to orientation sign $*F=|F|\alpha\wedge\beta$. Taking $d$ shows $\alpha\wedge d\beta=0$ by comparing components containing $\alpha$ since $d*F$ is proportional to $*\alpha$. Also $\mathcal L_K\beta=0$ by isometry invariance, hence $\iota_Kd\beta=0$. Together these give $d\beta=0$. Further $d*\beta=\pm F\wedge F/|F|=0$.

Write $\beta=dr$ by simple connectivity. Completeness makes the unit gradient flow global and $r$ grows at speed one, giving the product coordinates from $r=0$. Coclosedness gives zero mean curvature. Since $\nabla_V K=0$ and $[K,V]=0$, $S(K)=0$. Tracing the normal Riccati equation gives $\|S\|^2=-\operatorname{Ric}(V,V)$, proving the last assertion.

## Limits

The product coordinates allow varying $g_r$. The proof uses dimension four and the constancy of $|F|$. A closed normal can have periods without simple connectivity. I did not check the rest of the low-dimensional classification.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Four-dimensional spacetime does not make Wilson configuration space four-dimensional. Nor is there a constant nonzero Ricci eigenvalue for translations of flat spacetime.
