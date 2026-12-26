---
name: Holomorphic splitting from a Hölder trace
does: Splits an additive jump using accuracy only on a real face with polynomial loss in the margin.
use_when: Approximation controls a trace but no common complex normal neighborhood of that trace.
kind: local-to-global
field: Several complex variables
status: proved
checked: Reader checked cancellation of the partition derivatives and the nonlinear error identity. The quantitative elliptic estimates were not reconstructed.
source: §4, real interface https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-complex-K3-surface-is-Oka-September-23-2026/build/sections/globalization.tex#L360-L538)
found: 2026-12-26
---

## Statement

PROVED · For bounded compact convex \(Q\subset\mathbb C^n\), write \(Q_r\) for its open \(r\)-neighborhood, \(M_r=Q_r\cap\{\operatorname{Im}z_1=0\}\) and \(Q_r^\pm\) for the open sides. Fix \(0<\alpha<1\) and a bounded range of \(r>0\). Suppose \(u\) is vector-valued on \(M_r\times B_b\), \(B_b\) a complex parameter ball, uniformly \(C^\alpha\) in the base, holomorphic in \(z'=(z_2,\ldots,z_n)\) on slices and holomorphic in the parameter. For \(0<h<\min(r/2,1)\) there are linear operators producing holomorphic \(a^\pm\) on \(Q_{r-h}^\pm\times B_b\), continuous to the face, with \(a^+-a^-=u\) there and
\[
\sum_{\pm}\big(\|a^\pm\|_\infty+\sup_v\|a^\pm(\cdot,v)|_{M_{r-h}}\|_{C^\alpha}\big)
\le Ch^{-p}\sup_v\|u(\cdot,v)\|_{C^\alpha(M_r)} .
\]
The constants depend on geometry, dimensions, the range and \(\alpha\), with fixed integer \(p\).

## Why it works

PROVED · Use local Cauchy integrals of a cutoff times \(u(t,z',v)\) over real \(t\) on boxes of size comparable to \(h\). Their jumps agree. Patch pairs \(c_i^\pm\) using the same smooth partition \(\theta_i\). CHECKED · In the central band the side derivatives equal \(\sum_i\bar\partial\theta_i(c_i^\pm-c_0^\pm)\). Each difference has matching traces, hence extends holomorphically by Morera. Thus the derivatives are restrictions of a single smooth closed form even though the trace is only Hölder. CITED · A fixed linear weighted \(L^2\) solution of \(\bar\partial\), followed by interior estimates, supplies one correction to subtract on both sides, preserving the jump and auxiliary holomorphic dependence.

CHECKED · For a transition \(\mathrm{id}+c\) and split \(b-a=c\), the conjugated residual satisfies \(d=c(v+a)-c(v)-[b(v+d)-b(v)]\). Derivative bounds on smaller parameter balls make the first difference quadratic and the second contractive for small data.

## Limits

ARGUED · Uniform continuity alone does not give the stated singular-integral bound. Nonlinear iteration consumes parameter and base margins. No numerical universal smallness threshold is asserted.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use seen. Matching real conditional laws provides no tangential holomorphy or uniform Hölder estimates in growing dimension.
- Oka approximation on nonprojective surfaces (2026-12-26) · ARGUED, test for local enlargement with passive holomorphic parameters before applying face-by-face gluing.
