---
name: Regularized Fisher energy under multiplicative noise
does: Bound a singular Hessian trace with no inverse lower bound on the density and cancel a coupled entropy drift.
use_when: A nonnegative field touches zero and the noise is its product with spatial modes.
kind: bound
field: Stochastic partial differential equations
status: proved
checked: Assistant differentiated the regularized integrand and checked the residual at zero sets
source: https://arxiv.org/pdf/2612.36983 Lemmas 4.12–4.13 and Cor. 4.15 pp. 22–25, Lemma 4.17 p. 26
found: 2026-12-29
---

## Statement

PROVED (energy algebra). On a bounded interval take \(w\in H^2,\ w\ge0,\ w'=0\) at both ends, \(u\in H^1,\ u\ge0\), \(z=w+\epsilon\) with \(0<\epsilon\le1\). Put \(I=\frac12\int w'^2/z,\ P=-w''/z+w'^2/(2z^2)\). Real \(C^1\) modes satisfy pointwise \(\sum e_j^2=2a,\ \sum e_je_j'=0,\ \sum(e_j')^2=2b\) with finite constants. Then
\[
 \tfrac12\sum_j D^2I[we_j,we_j]=a\epsilon^2\int w'^2/z^3+b\int w^2/z\le2a I+b\int w.
\]
Also \(\int P w''=-\int z((\log z)'')^2\), and
\[
 \int Puw=\int\frac{u(w+2\epsilon)w'^2}{2z^2}+\int u'w'-\epsilon\int u'w'/z .
\]

## Why it works

CHECKED. The second variation in direction \(l\) is \(\int(zl'-lw')^2/z^3\). Substitution leaves \(\epsilon e_jw'+zw e_j'\) inside the square. In the diffusion identity the difference integrates to the boundary term \(-[w'^3/(2z^2)]\). In the consumption identity integrate once and use \(w/z=1-\epsilon/z\). Pair drift \(-uw\) with the regularized entropy of \(u\) under flux \(-\partial_x(uw')\) and zero boundary flux. The mixed terms reduce to \(\epsilon u'w'(1/z-1/(u+\epsilon))\), dominated by \(2|u'w'|\) and vanishing a.e. since weak derivatives vanish a.e. on level sets.

## Limits

ARGUED. Passing under a space-time expectation requires integrability of the majorant at the chosen stopping time. The diffusion identity uses one dimension. I did not audit the stochastic approximation or all moment estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested. A density-based approach must first bound the summed squared derivatives of the noise modes independently of the mesh. Divergence of \(b\) without cancellation defeats this application. A stochastic-time bound alone would not bound the physical Hamiltonian.
