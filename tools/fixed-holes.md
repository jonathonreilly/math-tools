---
name: Recovering a winding cost by confined slit patches
does: Compute the limiting cost of a non-exact flat shift by restoring cuts inside liftable patches.
use_when: Gaussian convergence holds for ordinary heights but the prescribed periods prevent a global lift.
kind: local-to-global
field: Integer height fields
status: proved
checked: CHECKED the loss identity, change of normalization, variational lower limit and circular cost. The cited mixed height limits and localization estimates remain inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Critical-Spin-Field-of-the-Planar-XY-Model-October-5-2026/paper.pdf §§2.2–2.3, 3.1–3.3 (3)–(6), §4.3 and §5.2 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §6, critical height coefficient
found: 2026-12-22
---

## Statement

**PROVED.** Let \(U\) be a bounded connected rectilinear polygon with simple outer boundary and finitely many disjoint simple polygonal hole closures strictly inside it. Use dyadic vertices, positive side lengths and no point contacts. Discretize with free boundaries at mesh \(1/n\) by consistently rounding each common coordinate line to a common array division (bounded lattice error). On nearest-neighbor edges oriented once put weights \(p_b(j)=e^{-b}I_j(b)\) at increment \(2\pi j\), with \(I_j\) the modified Bessel function. Sum over heights in \(2\pi\mathbb Z\) modulo one constant. At the planar XY free-spin mass threshold \(b_c\), let \(Z(\alpha_n)\) use increments \(\nabla h+\alpha_n\), for a flat \(2\pi\mathbb Z\) connection with fixed hole periods \(2\pi k_i\). For a smooth closed form \(\omega\) near \(\overline U\) with these periods,
\[
 Z(\alpha_n)/Z(0)\longrightarrow
 \exp\!\left(-\frac{1}{2a}\inf_{g\in H^1(U)}\int_U|\omega+dg|^2\right),\qquad a=8\pi .
\]
**CITED.** The critical coefficient, finite precision comparisons and Gaussian limits for mixed pin and average data enter separately.

## Why it works

**PROVED.** Stream functions constant near each boundary give the dual upper bound by exponential tilting and releasing cells. For a lower bound fix smooth \(g\) and a local primitive \(v\) of \(\omega+dg\). Match jumps of its branches to \(\alpha_n\). Sum over translation copies with additional exponent \(-\sum_Q(h_Q-v_Q)^2/2\) on cell averages at side \(d\), using zero centers in the denominator. Precision comparison lowers the ratio. Slit holes along narrow strips by removing edges on their banks. Use fixed positive buffers and align cells. Each piece now admits a lift. At fixed \(d\), Gaussian completion gives the cost
\[
 \inf_u \left(a^{-1}\|\nabla u\|_2^2+\sum_Q(u_Q-v_Q)^2\right)/2.
\]
Trying \(v\) bounds this above. Cell Poincaré forces bounded-cost \(u\) to converge to \(v\) in \(L^2\) as \(d\downarrow0\), giving the reverse bound. The integrals add because only interfaces were removed.

**CHECKED · Restoration.** At fixed separating band data \(u\), set \(K^s(u)=Z_{\rm joined}^s(u)/Z_{\rm cut}^s(u)\), \(d_0=K^0(0)\), and \(F=Z^s/Z^0\). Precision comparison gives \(K^s\le d_0\). Summation gives
\[
 L_s=\sum_u\frac{Z_{\rm cut}^s(u)}{Z_{\rm cut}^0}(1-K^s(u)/d_0),\qquad
 F_{\rm joined}=(F_{\rm cut}-L_s)/(1-L_0).
\]
In a larger liftable patch the joined and cut costs agree in the limit. Pinning a region \(H\) containing the endpoints bounds \(1-L_0\) below by \(e^{-D}\), where \(D=\log[\Pr(H=0,p=0)/(\Pr(H=0)\Pr(p=0))]\) for the centered cut law and guard \(p\). Thus \(L_s\to0\) locally by subtraction. To transfer globally, cut the artificial patch boundary too. The ratio of centered probabilities of zero guard before and after this second cut equals \(R(0)/E R\) for its restoration factor \(R\), hence is at most \(e^{D'}\) by the same pin argument. Prescribed-data comparison and exterior ratio at most one now give \(L_s^{\rm global}\le e^{D'} L_s^{\rm patch}\). The nonnegative loss is essential.

## Limits

**PROVED.** Separated pin interactions vanish with the mesh limit **first**, then \(d\downarrow0\), and finitely many restorations. This gives no rate for shrinking holes. For long annuli one also needs pins modulo translations. A weak penalty on one mean projects to a factor \(\sqrt{2\pi\gamma}\sum_k e^{-\gamma(t+2\pi k)^2/2}\) differing from one by at most \(2\sum_{j\ge1}e^{-j^2/(2\gamma)}\), uniformly even on rare events.

**CHECKED.** Unit circulation on each circle costs at least \(2\pi/r\) per radial length by Cauchy–Schwarz, attained by the angle. Thus the circular energy \(2\pi\log(R/r)\) adds exactly across a cut, explaining the small error in nearly circular [kernel joins](kernel-stability.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try a center-flux insertion on overlapping patches. First check whether at fixed boundary data a single reference caps the shifted and unshifted restoration factors. Without that sign the local cancellation cannot be transferred as above. Flat abelian shifts alone cannot distinguish the gauge groups.
