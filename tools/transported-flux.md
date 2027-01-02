---
name: A small integral flux from transported volume
does: Build a closed form of unit period and small supremum norm by advecting a diffuse source through a band.
use_when: A flow expands volume faster than radial escape and the outer boundary generates the relevant homology.
kind: construction
field: Minimal hypersurfaces
status: proved
checked: Codex checked the support selection, flux normalization and conformal norm by hand.
source: https://arxiv.org/pdf/2612.37272 §§3–5, Lemma 3.1, Proposition 4.2 and (4.4), pp. 8–12
found: 2026-12-29
---

## Statement

PROVED in the minimal immersion setting. CHECKED sufficient version. On a complete oriented three-manifold let $d$ be distance from $p$, $Y$ smooth with $\operatorname{div}Y=3$ and $|Y|\le d$. Let $\tilde g=\rho^{-2}g$ with $0<\rho^2\le R^2+d^2$ smooth, $R>0$. Suppose compact smooth domains $D\subset\operatorname{int}K$ enclose $B_R(p)$ inside $D$, $V=K\setminus\operatorname{int}D$ lies at $d\ge jR$ for $j\ge2$, and $[\partial K]$ generates $H_2(V;\mathbb Z)$. For $0<m<\operatorname{Vol}_g B_R(p)$ there is a smooth closed two-form on $V$ with integral periods, outer integral 1 and
\[
 \|\alpha\|_{\infty,\tilde g}\le (1+j^{-2})R^3/(3m).
\]

## Why it works

Linear growth gives a complete flow $\Phi_t$. Since $\operatorname{Vol}(\Phi_{-T}K)=e^{-3T}\operatorname{Vol}K$, choose $T$ large and $0\le\psi\le1$ smooth of mass $m$ supported inside $B_R\setminus\Phi_{-T}K$. Set $\psi_t=e^{-3t}\psi\circ\Phi_{-t}$ and
$\alpha=m^{-1}\int_0^T\psi_t\,\iota_Y dV_g\,dt$.
The continuity equation gives $d\alpha=(\psi-\psi_T)dV_g/m$, zero on the band. Stokes on $K$ gives the generator integral. A contributing time satisfies $t\ge\log(d/R)$ since distance grows at most exponentially. Thus $|\alpha|_{\tilde g}\le\rho^2 d(R/d)^3/(3m)$.

For a minimal immersion take $Y=\nabla|F-F(p)|^2/2$ and $\rho^2=R^2+|F-F(p)|^2$. The paper combines the [band bound](twisted-band.md) with stability giving spectral bottom $7/4$. On bands of diverging width this yields $m\le32\pi R^3/21$.

## Limits

The volume Jacobian, distance control and generation of homology are separate requirements. CITED · The paper uses a vanishing theorem to get the topology. I did not verify that theorem or the concluding curvature estimate.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct transfer. A globally positive constant divergence is impossible on a compact boundaryless gauge configuration manifold by integration. An open region would need a separate boundary and escape argument.
