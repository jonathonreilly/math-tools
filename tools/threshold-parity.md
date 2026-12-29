---
name: Threshold parity under Abel integration
does: Read a spectral edge power from an analytic amplitude and decide which edge remains branched after integration.
use_when: Positive channels can share a threshold and odd Taylor terms threaten apparent cancellation.
kind: bound
field: Spectral analysis
status: proved
checked: Codex checked the radial Jacobian, antipodal cancellation and the beta integral.
source: https://hexagonmath.org/2612.06830v3 §4 antipodal threshold lemma
found: 2026-12-26
---

## Statement

PROVED in relative rapidities. Take $N\ge2$, masses $m_i>0$, $\Lambda=\sum m_i$, $\phi_1=0$ and free $\phi_2,\ldots,\phi_N\in\mathbb R$. Push $|F(\phi)|^2d\phi$ forward by
$$A=\Lambda^2+2\sum_{i<j}m_i m_j(\cosh(\phi_i-\phi_j)-1),$$
where $F$ is real analytic near zero with first nonzero homogeneous term of degree $d$. For small $x>0$ the local density is $\rho(\Lambda^2+x)=x^\alpha H(x)$ with $\alpha=(N-3)/2+d$ and analytic $H$, $H(0)>0$. The transform
$$B(t)=\pi^{-1}\int_\Lambda^t M\rho(M^2)(t^2-M^2)^{-1/2}\,dM$$
has exponent $\alpha+1/2$ at $\Lambda$ with analytic positive-leading factor.

## Why it works

CHECKED. Write $\phi=Rv$, $w=R^2$. Then $A-\Lambda^2=w\,a(w,v)$ with $a(0,v)=\sum m_i m_j(v_i-v_j)^2$ summed over $i<j$, uniformly positive. Invert for $w$ analytically on the sphere. The Jacobian contains $\tfrac12w^{(N-3)/2}$. Opposite directions kill odd Taylor terms and the squared first nonzero form integrates positively. Substitution $M=\Lambda+(t-\Lambda)s$ leaves the finite beta integral with exponents $\alpha,-1/2$.

## Limits

At the same threshold positive channels cannot cancel the first fractional power with an analytic term. Integer powers may disappear under differentiation. This does not justify a uniform infinite-sector sum. Degenerate minima and zero masses require new analysis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The assumption of strictly positive constituent masses begs the question for a first threshold. The dimension also differs.
