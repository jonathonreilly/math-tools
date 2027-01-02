---
name: A collapsing disk with a Hamilton–Jacobi exterior
does: Give a logarithmically improved upper bound on the cost of suppressing a positive two-dimensional heat observable.
use_when: A quadratic control cost is scale critical and the target is supported in a bounded observation window.
kind: multiscale
field: Variational PDE
status: claimed
checked: CHECKED the leading action, exterior cancellation and a repair of the spatial cutoff. No probabilistic limit verified.
source: https://arxiv.org/pdf/2612.36338v1#page=37 PDF pp. 37–42, Appendix on the lower-tail trial construction, especially spatial cutoff on p. 40 and terminal matching
found: 2026-12-28
---

## Statement

**ARGUED by the paper with a repair below.** Fix $T>0$ and bounded nonnegative compactly supported $f$ on $\mathbb R^2$ with positive integral. Let $I(H)$ be the infimum of $\frac12\int_0^T\int\rho^2\,dx\,dt$ over controls for $\partial_t Q=\Delta Q/2+\rho Q$, $Q(0)=1$, $\log\int fQ(T)=H$. Allow positive classical trial solutions piecewise smooth in time and continuous at junctions. Then
$$\limsup_{H\to-\infty}\frac{(\log|H|)^2 I(H)}{|H|^3}\le\frac{4\pi}{3}.$$
This concerns a deterministic control problem.

## Why it works

**CHECKED.** Choose $\operatorname{supp}f\subset B_{A/2}$, $0<\tau_0<T$, $\tau=T-t$, $\tau_1=A^2/b^2$, $L=\log(\tau_0/\tau_1)$ with $b$ large. On $[\tau_1,\tau_0]$ set $z=|x|/(b\sqrt\tau)$ and $h=b^2(\log(\tau/\tau_0)/8+G(z))$. For $z\le1$ take $G=(z^2-1)/4$. The control $h_t-(\Delta h+|\nabla h|^2)/2$ is $-(b^2+4-|x|^2/\tau)/(8\tau)$. Integrating its square with area element $\pi\tau\,d(|x|^2/\tau)$ gives action $\pi b^6 L/384+O(b^4L)$.

Continue by integrating $G'=(z-\sqrt{z^2-1})/2$, blending from $z/2$ with a smooth step on $[1,1+b^{-2}]$. The outer derivative solves $(G')^2-zG'+1/4=0$, cancelling the inviscid control. In the blend the quadratic residual is $O(b^{-2})$ and $G''=O(b)$, costing $O(b^2L)$. Outside, $z=\cosh u$ makes the remaining radial integral proportional to $\int e^{-4u}/(\sinh u\cosh u)\,du$ from $u\asymp b^{-1}$, costing $O(b^2L\log b)$.

**CHECKED repair.** A smooth cutoff equal to $s$ below $-1$ and zero above $0$ cannot have derivative at most one. Its integral over the intervening unit interval forces derivative one throughout. Instead use $\Theta(s)=s(1-\chi(s+1))$ for a smooth increasing step $\chi$ from zero to one on $[0,1]$ constant outside. Both derivatives are bounded independently of $b$. Use $\Theta(h)$ in the bulk. On $-1\le h\le0$, $r\asymp b$ and $\partial_r h\asymp b$ by the explicit slopes ($G(z)=\log z/4+O(1)$ at infinity). The strip has area $O(1)$, so the added squared-gradient term costs $O(b^4)$ even with the larger derivative bound. Away from this strip the control is unchanged or zero.

Ramp from zero to the initial bulk profile by a fixed smooth time multiplier and freeze the final one for time $\tau_1$. The paper bounds each end cost by $O(b^6)$. Put $Q=\exp(h_{\rm patched})$. On the support of $f$, $H=-b^2 L/8+O(b^2)$ continuously in $b$. Elimination gives $8^3\pi/384=4\pi/3$ since $L\sim\log|H|$.

## Limits

I did not independently bound every endpoint derivative. The printed cutoff requires the change above. Neither sharpness nor the stochastic large-deviation principle follows from this trial.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. An action upper bound for a rare event gives no upper bound on the signed finite-volume pressure defect. The paper's proposed two-dimensional stochastic heat large-deviation principle remains a natural target for testing the deterministic cost.
