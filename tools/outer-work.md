---
name: Common outer profile in a difference of work integrals
does: Cancel a quadratic correction at its natural scale while retaining the body-dependent first variation.
use_when: Two problems have the same leading far field and an energy identity, but strong convergence is too slow to expand each square.
kind: comparison
field: Viscous flow asymptotics
status: proved
checked: CHECKED the energy identity, scaling and cancellation rate by hand, conditional on the outer estimates.
source: https://arxiv.org/pdf/2612.39873v1 §§7.1–7.3 and Appendix D.2–D.4 (D3)–(D7), PDF pp. 35–38
found: 2026-12-26
---

## Statement

PROVED step in abstract notation. In a real Hilbert space take two cases $i=1,2$, closed subspaces $K_i$, inputs $Z_i$, $z_i=P_{K_i}Z_i$. Suppose $z_{i,R}=z_i+p_{i,R}\in K_i$ satisfies
$$\|z_{i,R}\|^2=\langle z_{i,R},Z_i+f_{i,R}\rangle.$$
Suppose linear dilations satisfy $\langle D_R a,D_R b\rangle=R\langle a,b\rangle$ for $0<R<1$. For fixed common $p,f$ assume
$$\|p_{i,R}-D_Rp\|+\|f_{i,R}-D_Rf\|=O(R(1+\log^2 R)).$$
With $\delta$ meaning case 1 minus case 2 at the same $R$,
$$ R^2\delta(\|z_R\|^2-\|z\|^2-2\langle z,f_R\rangle)
=O(R^{7/2}(1+\log^2 R))=o(R^3).$$

## Why it works

CHECKED. Orthogonality replaces $Z$ by $z$ in the pairing. Expand both sides to get exactly $2\langle p_R,f_R\rangle-\|p_R\|^2$ inside the difference. Each case has leading term $R(2\langle p,f\rangle-\|p\|^2)$. Every cross error is $O(\sqrt R\,R(1+\log^2 R))$ and the squared error is smaller. In three dimensions $D_Rp(x)=R p(Rx)$ has precisely this scaling in the gradient norm.

The source matches the sphere and disk by Stokes resistance, keeps the common Oseenlet unexpanded and subtracts velocity tensors before estimating their norm. Skew convection gives the energy identity. In (D6) the authors control boundary effects by splitting the Fourier integral. A separate estimate for the trilinear work completes (D7).

## Limits

A bound $p_R=O(\sqrt R)$ alone allows different order-$R$ squares. The product $\langle z,f_R\rangle$ still depends on the body. The stronger error in (D7) does not apply to that term. I did not verify the entire exterior flow construction, asymptotic coefficients or numerical fits.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, worth testing for the mixed term. Couple a blocking step on 16 small tori and one doubled torus at identical bare coupling. Compare the large correction vector to the direct sum of the 16 small ones after a specified isometric identification. Subtract the common part before taking norms. Reject the approach if there is no common leading profile. The remaining pairing with the seam needs its own nonabelian estimate. No Wilson profile estimate yet.

  **CHECKED failure of bulk cancellation alone.** As a control take a real periodic lattice Gaussian with precision $m^2 I-\Delta$ for the nearest-neighbor Laplacian. Use $m=D^{-2}$ on both four-tori, $D\ge3$. The physical mass tends to zero when $D$ times the lattice spacing stays fixed. In any one-axis doubling $n\to 2n$ each real spatial mode of eigenvalue $\lambda$ for $-\Delta_{\rm space}$ has $2\cosh\omega=2+m^2+\lambda$. Its time determinant is
  $$\prod_{j=0}^{n-1}2(\cosh\omega-\cos(2\pi j/n))=4\sinh^2(n\omega/2)$$
  by factoring through the roots of unity. The common extensive term cancels exactly. The mode contributes $\log\coth(n\omega/2)>0$ to $2\log Z_n-\log Z_{2n}$. In the first doubling take just one real first harmonic, $\lambda=4\sin^2(\pi/D)$. Then $D\omega\le\sqrt{D^{-2}+4\pi^2}<7$. With telescoping weight eight its contribution alone exceeds $16e^{-7}>1/100$. Every remaining contribution is positive. This witness avoids the spatial zero mode.

  The response survives subtraction too. Differentiating the single-mode defect in $(mD)^2$ at fixed $D$ gives $-1/(2D\sinh\omega\,\sinh(D\omega))$, tending to $-1/(4\pi\sinh(2\pi))$ along this example. Thus a scheme using only a common bulk profile can leave a finite first variation. This control tests a proposed inference, without identifying Wilson theory with a free scalar.
