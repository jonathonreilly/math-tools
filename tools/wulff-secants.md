---
name: Two fixed secants for moving Wulff derivatives
does: Pass from values of projected capacities to signed first differences with no relation between the two small parameters.
use_when: The observable is a mean of powers of positive concave functions and differentiating the value error would amplify it.
kind: comparison
field: Convex geometry
status: proved
checked: Codex checked the signed squeeze and the uniform quadratic error by hand.
source: https://arxiv.org/pdf/2612.41163v1, pp. 1–3, 7, 11–13, Theorem 1.1(2) and Lemma 3.3
found: 2026-12-26
---

## Statement

PROVED. Let \(n\ge3,\ 1\le k\le n-2,\ d=k+2,\ s=k+1\). For a convex body \(A\subset\mathbb R^n\), write \(h_A(u)=\max_{x\in A}x\cdot u\), \([g]=\{x:x\cdot u\le g(u)\ \forall u\in S^{n-1}\}\). Put
\[
C_p(A)=\frac{n!\kappa_n}{d!(n-s)!\kappa_d}
\mathbb E_D\,\mathrm{Cap}_p(A|D),\qquad
J(A)=[z^{n-s}]\,\mathrm{vol}_n(A+zB).
\]
Here \(D\) is a Haar \(d\)-plane, projection is orthogonal, \(B\) the unit ball, \(\kappa_i\) its \(i\)-dimensional volume and capacity the infimum of \(\int_D|\nabla v|^p\) over smooth compactly supported \(v\ge1\) on the projection.

Let \(K_i\to K\) in Hausdorff distance, all convex bodies with \(0\in\mathrm{int}\,K\) after a common translation. Let continuous spherical \(f_i\to f\) uniformly, \(1<p_i<2,\ p_i\to1,\ 0\ne t_i\to0\). If \(J([h_K+tf])\) is differentiable at zero, then
\[
\frac{C_{p_i}([h_{K_i}+t_if_i])-C_{p_i}(K_i)}{t_i}
\longrightarrow \left.\frac d{dt}J([h_K+tf])\right|_0 .
\]
It suffices that the degree-one extension of \(f\) be linear on each normal cone \(\{u:h_K(u)=x\cdot u\}\) of dimension at most \(n-k\) (CITED, Xi).

## Why it works

Wulff interpolation contains the Minkowski interpolant. CITED capacitary Brunn–Minkowski makes each projected capacity to power \(1/q\), \(q=d-p\), concave in the step. The common ball sandwich bounds these roots above and away from zero on a common interval. CHECKED on its middle half their secant slopes are bounded by oscillation divided by the margin. Taylor expansion back to power \(q\) thus costs \(O(|t|)\) in a slope, uniformly for \(p\le3/2\), since \(q(q-1)x^{q-2}\) is uniformly bounded there. For \(0<|t|\le a\) either signed root slope lies between those at \(a,-a\). Hence the averaged slopes satisfy \(B_i(a)-Ca\le B_i(t)\le B_i(-a)+Ca\). At fixed steps use Lemma 2.1 and continuity of the Wulff bodies, then send \(a\) to zero.

## Limits

The constant depends on inradius, outer radius, speed bound and dimensions. A corner gives only an interval. The fixed-step squeeze also shows necessity for convergence along every sequence by choosing the index large separately at each signed step. I did not rebuild the capacity convergence theorem or the fan classification.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed for the direct pressure difference. The two log partitions separately have convex slopes. Subtracting their bounds pays both extensive curvatures. Test whether the bulk-subtracted function itself has a uniform one-sided curvature bound before using secants. Even that would still need group-specific input.
