---
name: Boundary area deficits by reversing chords
does: Reduce a boundary area bound to a symmetric inequality in length and two endpoint angles.
use_when: Radial comparison singles out one endpoint while a divergence estimate singles out the other.
kind: comparison
field: Riemannian geometry
status: proved
checked: CHECKED by Codex on divergence cancellation on the smooth locus, reversal factors and the Poincaré correction.
source: https://hexagonmath.org/pdf/2612.08172v1 pp. 2, 5–7, Lemmas 2.2–2.3 and Proposition 3.1, pp. 15–19, §6
found: 2026-12-26
---

## Statement

PROVED conditional reduction in the proposed proof. Take a compact connected smooth Riemannian manifold of dimension \(m+1\) with \(3\le m\le7\), nonnegative Ricci curvature and smooth nonempty boundary \(\Sigma\) with outward principal curvatures at least one. Write \(A=|\Sigma|,\ H\) for the sum of principal curvatures. At a regular ordered boundary pair \(p,x\) take the unique nonconjugate minimizing unit-speed chord. Let \(2t\) be its length, \(a,b\) the positive cosines with the inward initial and outward final normals.

Take continuous \(w>0\) on \([0,1]\), \(g_p(t)\ge c>0\) jointly continuous with its first \(t\)-derivative for \(t>0\), with uniform orders \(O(t^{3-m}),O(t^{2-m})\) respectively at zero. Let \(U_p(x)\) be integrable on \(\Sigma^2\) with nonnegative integral in \(x\) for almost every \(p\). Put
\[
 D_g(t,z)=g(t)(m/(2tz)-(m-1)-z^{-2})+g'(t)(z^{-1}-z)/2,
 \quad F_p(x)=t^m(1+D_{g_p}(t,b)+U_p(x)).
\]
If almost everywhere \(F_p(x)+F_x(p)\le bw(a)+aw(b)-dW,\ W=(t-a)^2+(t-b)^2,\ d>0\), then
\[
 2^m\!\int_{\text{inward hemisphere}}\!w(a)\,d\theta-A
 \ge c\int_\Sigma(H-m)+\frac d{2A}\int_{\Sigma^2} W/t^m .
\]

## Why it works

The endpoint change of variables gives \(b\,dA_x=J(2t,\theta)d\theta\) and Ricci comparison gives \(J\le(2t)^m\). CHECKED. For \(r=2t,V=\nabla_\Sigma r\), differentiating \(V/b\) cancels the normal Hessian and yields \(\Delta_M r/b-H-\mathrm{II}(V,V)/b^2\) for its divergence. Thus \(D_g-\operatorname{div}_\Sigma(gV/b)\ge g(H-m)\). The paper uses semiconcavity and upper Hessian bounds at cuts. Divide the two-point inequality by \(2t^m\), swap \(p,x\) and integrate. The constant integrates to \(A^2\).

In dimension eight take \(U_p\) a positive multiple of \(4t^2(1-b^2)-7(1-2t^2-\mu_p)^2\), with \(\mu_p\) the mean of \(1-2t^2\). CITED Xia's boundary eigenvalue bound makes the integral nonnegative. Reversal changes the mean. The paper bounds the two means independently.

## Limits

The weights must be constructed. I did not check the cut-locus passage, global rigidity, all Bernstein certificates or the reported partial Lean project. The headline conjecture is outside this check.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Adding a Poincaré remainder would be circular if it needed the sought gap.
- Wang's boundary area conjecture in higher dimensions (2026-12-26). ARGUED, open. Test compatibility of the second variation at \(a=b=t\) with positive normalized angular weight before global certification.
