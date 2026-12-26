---
name: Flattening a weighted tangent space before reflection
does: Build a contractive automorphism between sphere points by changing the density and shrinking only tangent directions.
use_when: The quadratic part of a power increment has a weight depending on the base function.
kind: construction
field: Banach space geometry
status: proved
checked: CHECKED the change of variables, gauge correction and coarse reflection bound by hand. Sharp near-two distortion not checked.
source: https://hexagonmath.org/2612.08115v1 §§6–7, change of measure, tangent increment and reflection lemmas
found: 2026-12-26
---

## Statement

PROVED. On real or complex \(L_p[0,1]\), \(2<p<\infty,\ 0<\alpha\le1/p\), let \(N\) be the gauge of \(\Phi(f)=\int(|f|^2+\alpha)^{p/2}\le1\). Then \(\|f\|_p\le N(f)\le(1-\alpha)^{-1/2}\|f\|_p\). For any \(N\)-unit \(x,y\) there is an invertible linear \(T\) sending \(x\) to \(y\), contractive in \(N\), with inverse bounded only in terms of \(p\).

Set \(b_x=(|x|^2+\alpha)^{1/2},\ G_x(t)=\int_0^t b_x^p,\ J_xh=(h/b_x)\circ G_x^{-1},\ E_x=\ker\int b_x^{p-2}\bar x\,(\cdot)\). For \(h\in E_x\),
\[
 a_p D(J_xh)\le N(x+h)^p-1\le A_p D(J_xh)/(1-p\alpha/2),
 \quad D(g)=\int\max(|g|^2,|g|^p),
\]
with \(a_p=(p/2)e^{-2(p-2)(1+\log2)},\ A_p=p(p-1)2^{p-2}/2\).

## Why it works

Apply the Hilbert-vector Taylor remainder to \((x,\sqrt\alpha)+(h,0)\). The tangent linear term integrates to zero. The remaining integrand is comparable to \(\max(b_x,|h|)^{p-2}|h|^2\), with lower constant from Jensen applied to \(\log|t-r|\) on each segment. CHECKED. Substitution gives \(D\) exactly. If \(u=N(x+h)\ge1\), the gauge equation gives \(0\le u^p-\Phi(x+h)\le(p\alpha/2)(u^p-1)\) by Hölder.

The \(L_p\) isometry \(J_x\) makes \(E_x\) perpendicular in \(L_2\) to \(J_xx\), whose modulus is at most one and norm at least \(\sqrt{1-\alpha}\). Reflect the normalized vectors after a phase choice making their inner product real nonpositive, then undo the phase. The reflection vector has sup norm at most two. Thus the unitary \(R\) and inverse have \(L_p\) norm at most five, and \(D(Rg)\le(1+5^p)D(g)\). Take \(V=J_y^{-1}RJ_x\) and \(T(ax+h)=ay+cVh\), \(c^2=\min(1,a_p(1-p\alpha/2)/(A_p(1+5^p)))\). Since \(D(cg)\le c^2D(g)\), the tangent inequality gives contractivity by homogeneity. Norm-one radial projections and complementary projections bounded by two control the inverse.

## Limits

The positive regularizer makes the charts invertible even where \(x\) vanishes. This gives bounded inverse, with no small displacement guarantee. The sharper \(1+O(p-2)\) estimate needs additional work.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for the pressure defect. A scalar pointwise density does not remove matrix curvature or interactions between links.
