---
name: Recovering a hidden drift from a scalar resolvent norm surface
does: Reconstruct the whitened drift up to orthogonal conjugacy by mixed derivatives in loading and frequency.
use_when: The same noise can be measured as both a physical uniform offset and frequency vary.
kind: rigidity
field: Stochastic inverse problems
status: proved
checked: CHECKED by Codex on the shifted Gram orientation and the degeneracy example. Generic observability theorem used as cited in the paper.
source: https://hexagonmath.org/2612.07512v1 — Exact noise-only completeness section, common-loading surface and exceptional offsets · [TeX 18](../work/18.txt) lines 112, 121, 388
found: 2026-12-27
---

## Statement

PROVED. For a real \(n\times n\) drift \(K\) with positive symmetric part, fixed diffusion \(D=LL^T>0\) and observable row \(e_0^T\) (the rows \(e_0^TK^j,\ 0\le j<n\), span), know the scalar
\(f(z)=\|e_0^T(K+zI)^{-1}L\|^2\)
near a real regular \(z_0\) in the complex plane. Then derivatives through total order \(2n-1\) determine \(A=L^{-1}KL\) up to orthogonal conjugation.

## Why it works

Put \(B=(A+z_0I)^{-1}\), \(v_i=e_0^TLB^{i+1}\). The coefficient of \((z-z_0)^i(\bar z-z_0)^j\) is \((-1)^{i+j}g_{ij}\) for \(g_{ij}=v_iv_j^T\). CHECKED. Stacking the first \(n\) rows as \(V\) gives \(M_0=(g_{ij})=VV^T,\ M_1=(g_{i+1,j})=VBV^T\). Multiplying rows on the right by \(B^{-n}\) gives the reversed shifted observability basis. Factor \(M_0=RR^T\) with \(R\) invertible. Return \((R^{-1}M_1R^{-T})^{-1}-z_0I\).

CITED in the paper, irreducibility of the determinant polynomial under independent diagonal offsets for a strongly connected drift. Its resultant with the root cofactor then supplies generic observable offsets. The source continues the invariant entropy analytically back to zero.

## Limits

A frequency line alone loses the mixed coefficients. Do not symmetrize \(M_1\). CHECKED. A skew rotation on an invariant orthogonal summand missed by the row is invisible to every common shift. Independent offsets change that test.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested. Try the rank test on a finite gauge-invariant sector before attempting reconstruction from a scalar probe. A symmetry-odd sector missed by the probe stays invisible to uniform loading.
