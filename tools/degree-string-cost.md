---
name: Quadratic defect forced by a graded string
does: Turn a long chain of independent degree shifts into a quadratic lower bound on summed projection errors.
use_when: One operation advances the actual degree alone and another moves both actual and internal degrees.
kind: bound
field: Equivariant topology
status: proved
checked: Codex derived an integer version by hand. Lean checked its index inequalities (shiftWindows).
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Infinitely-many-closed-geodesic-images-on-every-Riemannian-sphere-September-24-2026/paper.pdf §9.2, long degree gaps, using the normalized images in §8
found: 2026-12-26
---

## Statement

PROVED in §9.2 in proportional windows. CHECKED below is a rounded, finite version. Let $V=\bigoplus_{\ell\ge0} V^\ell$ be finite-dimensional over a field. Let $E_m\subset V$ be nested increasing subspaces for $m\ge0$ and w a linear degree-one map with $wE_m\subset E_{m+1}$. Put $P_k=P_{\le k}$,
$$
 D_k=\dim P_kV-\dim P_kE_{2k},\qquad
 H_k=\dim(E_{2k}\cap\ker P_k).
$$
Suppose a nonzero homogeneous vector in degree $A\ge0$ has nonzero iterates through $60b-1$ applications of w, b a positive integer. Then
$$
 \sum_{k\ge1}(D_k+H_k)\ge b^2 .
$$

## Why it works

CHECKED. Take W spanned by the 5b iterates in labels $[A+10b,A+15b)$. For $k\in[A+20b,A+22b)$ either every $D_k\ge b$, already costing $2b^2$, or some k loses fewer than b dimensions. Then $W\cap P_kE_{2k}$ has dimension ≥ $4b$. Lift a basis to $E_{2k}$, retaining arbitrary errors above k.

Apply $w^{40b}$. The chosen pieces are independent in $[A+50b,A+55b)$ and the errors can only vanish or land above $A+60b$. For **every** integer $k'\in[A+43b,A+45b)$, $2k+40b\le2k'$ and all output labels exceed $k'$. Nesting puts the whole independent family inside $E_{2k'}\cap\ker P_{k'}$. This costs at least $8b^2$. The two cutoff intervals are disjoint. Any linear bound on the sum now excludes strings of length proportional to the scale for large scale.

## Limits

PROVED. In the paper multiplication by v retains normalized root labels while increasing actual degree, giving nesting. Multiplication by w shifts both. A nonzero class in a quotient on which w is an isomorphism yields the required nonzero chain of representatives. A dimension estimate for a single cutoff, or a map mixing high errors back into selected labels, does not suffice. I did not verify every Gysin and resonance input.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Failed for a naive spin ladder. Tensoring an SU(2) spin with the fundamental has both raising and lowering channels. Thus the high-error part can return to the selected band. A one-way graded map compatible with the physical transfer weights would need a different construction.
- ARGUED · Closed-geodesic infinitude beyond spheres (2026-12-26) · Open. Test whether a quotient by global restrictions still carries an isomorphism across a long gap. Multiple global towers can interrupt it.
