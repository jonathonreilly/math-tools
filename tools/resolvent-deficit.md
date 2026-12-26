---
name: A resolvent remainder from nonorthogonal plane waves
does: Improve the phase-space upper bound for a Dirichlet Riesz mean by the mass lost through a full-space resolvent.
use_when: Inside and outside trial frames both resolve the identity but cease to be orthogonal on the domain.
kind: bound
field: Spectral theory
status: proved
checked: Pointwise split, rational comparison and rescaling (Codex, by hand)
source: https://hexagonmath.org/2612.08079v1 §2 Proposition 2.1, §3 Lemma 3.1 and §4.1 equation (4.1)
found: 2026-12-26
---

## Statement

PROVED. Let $\Omega\subset\mathbb R^d$ be open of finite positive volume, $d\ge2$. For its Dirichlet eigenvalues $\lambda_j$, $\Lambda>0$, $\sigma\ge1$, write $L_{\sigma,d}=(2\pi)^{-d}\int(1-|p|^2)_+^\sigma dp$. With the full-space Laplacian,
$$\sum_j(\Lambda-\lambda_j)_+^\sigma\le L_{\sigma,d}\Lambda^{\sigma+d/2}\langle1_\Omega,(1-\tfrac{d+2}{12\Lambda}\Delta)^{-1}1_\Omega\rangle.$$

## Why it works

Set $u_p=(2\pi)^{-d/2}1_\Omega e^{ipx}$ and $\gamma$ the spectral projection below $\Lambda$. For $\sigma=1$ the classical deficit is the sum of the inside vacancies $a\langle u_p,(1-\gamma)u_p\rangle$ and outside occupations $b\langle u_q,\gamma u_q\rangle$ integrated with $a=\Lambda-|p|^2>0$, $b=|q|^2-\Lambda>0$. Resolve squared norms by the frame and retain opposite-side pairs. CHECKED. Their two amplitudes add to $\langle u_p,u_q\rangle$. Minimizing $a|z|^2+b|P-z|^2$ gives $ab|P|^2/(a+b)$, sharper than $\min(a,b)|P|^2/2$ in [the lattice argument](spectral-surface.md).

At unit scale integrate $ab/(a+b)$ over $|p|<1<|p+k|$ to obtain $W(|k|)$. The paper slices perpendicular to $k$, reducing $1-W(2y)/W(\infty)$ to $g(y)=H(y)/(yH'(0))$ for $H(y)=\mathrm{pv}\int_{-1}^1(1-t^2)^{(d+3)/2}/(y-t)\,dt$. Integration by parts gives $y(1-y^2)g'+(1+Dy^2)g=1$, $D=d+2$. CHECKED. Substituting $u=(1+Dy^2/3)^{-1}$ leaves residual $2D(1+D/3)y^4u^2/3\ge0$. Multiply $u-g$ by $y|1-y^2|^{-(D+1)/2}$. The product increases from zero below one and decreases to zero above one. Thus $g\le u$. Rescaling $y=|k|/(2\sqrt\Lambda)$ and Plancherel give the resolvent. For $\sigma>1$ integrate the order-one inequality against $\sigma(\sigma-1)(\Lambda-t)^{\sigma-2}dt$ on $(0,\Lambda)$ using monotonicity of the multiplier.

## Limits

I did not independently rederive the full slice integral or check the Bessel and low-index arguments for the discrete sums. This controls a mean, with no individual eigenvalue bound of Pólya strength asserted here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. For a local frame of trial excitations, measure the overlap across a proposed physical threshold. Kill this application if one cannot identify the analog of the *classical* count to subtract, or if it diverges in lattice units. The resolvent profile is specific to the Euclidean dispersion.
- Pólya's individual eigenvalue conjecture (2026-12-26) — ARGUED, open. A difference quotient needs a lower bound on the other Riesz mean at a nearby level. A one-sided improvement alone cannot be differentiated.
