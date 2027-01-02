---
name: Removing a corner by reflecting inverse heights
does: Turn an oblique boundary condition at a right angle into a flat Hopf alternative with no derivative of the nonlinear operator.
use_when: A moving plane meets a constant-gradient surface orthogonally and the normal derivative is nonzero.
kind: rigidity
field: Fully nonlinear elliptic equations
status: proved
checked: CHECKED by hand, rationalized boundary condition and continuity of the mixed derivatives
source: https://arxiv.org/pdf/2612.35799v1 Propositions 3.1–3.2, pp. 6–12, and Appendix §5
found: 2026-12-26
---

## Statement

PROVED (local argument of [§3](https://arxiv.org/pdf/2612.35799v1#page=6)). In a neighborhood of \(0\) in \(x_1>0,t>0\), with \(x'\in\mathbb R^{n-1}\) including \(x_1,\ n\ge2\), let \(H\) be \(C^2\) up to both faces, nonnegative, zero on \(x_1=0\), and satisfy
\[
 \inf_{\lambda I\le A\le\Lambda I}\mathrm{tr}(AD^2H)-K|DH|\le0,\qquad
 H_t=\beta(x')\cdot D'H\quad(t=0),
\]
where \(0<\lambda\le\Lambda,\ K\ge0\), \(\beta\in C^1,\ \beta(0)=0\), and \(\beta(Rx')=R\beta(x')\) for reflection of \(x_1\). Then either \(H=0\) locally or \(H_{x_1}(0)>0\).

## Why it works

In the paper invert the increasing normal coordinate by \(u(x',h)=t\), normalize the boundary gradient to one and subtract the reflected height. The common source \(f(t)\) cancels. For boundary graph \(g=h(\cdot,0)\), \(h_t=\sqrt{1+|Dg|^2}\). CHECKED rationalizing its difference gives \(\beta=(Dg+Dg_R)/(\sqrt{1+|Dg|^2}+\sqrt{1+|Dg_R|^2})\), with \(g_R=g\circ R\). At tangency the forbidden derivative is zero.

Pull back by \((z',s)\mapsto(z'-s\beta_{|s|}(z'),s)\) with radial mollification at scale \(|s|\) and a local symmetric cutoff. The first component retains its sign by oddness. Subtracting the affine Taylor polynomial gives \(D^2\beta_\sigma=O(\omega(\sigma)/\sigma)\) in space and scale, where \(\omega\) is the modulus of \(D\beta\). The factor \(s\) and vanishing first moment give a \(C^2\) map. Uniform ellipticity survives with bounded drift. CHECKED the new normal derivative is zero, hence so are its tangential derivatives. Even reflection is \(C^2\), and CITED strong minimum and Hopf lemmas apply on the half-ball.

## Limits

The inverse requires a lower bound on the physical normal derivative. Constants depend on that bound and chart norms. I did not verify all global moving-plane and boundary regularity inputs.

## Tried on

- Quantitative Serrin symmetry (2026-12-26) — ARGUED perturb the oblique data and ask whether the reflected seam error admits a scale-uniform barrier. Untested.
- Yang–Mills (2026-12-26) — ARGUED no corresponding monotone scalar height or overdetermined boundary condition seen.
