---
name: Certify the entire trace purity under common column errors
does: Replaces minimization of a normalized quadratic trace ratio over weights by a concave search for one operator and pointwise endpoint choices.
use_when: The boundary law in a positive mixture is uncertain and a few discordant rows spoil a uniform pairwise test.
kind: decay-and-gaps
field: Transfer operators and convex optimization
status: conditional
checked: CHECKED by Codex by hand. Lean 4.37.1 checked mixture scaling, the support and certificate inequalities and two examples. No cutoff-uniform Wilson input.
source: https://doi.org/10.5281/zenodo.25652725 §4.2 pp. 16–17 for shared endpoints only. Independent derivation using Hilbert space projection. See work/Global.lean and work/Affinity.lean
found: 2026-12-26
---

## Statement

CHECKED, original adaptation. On a measure space let \(y\mapsto v_y\) be strongly measurable in a separable real or complex Hilbert space. Assume \(0\le l\le u<\infty\) measurable and \(0<\int l\|v_y\|^2\le\int u\|v_y\|^2<\infty\). For measurable \(l\le w\le u\), set
\[
 A_w=\int w(y)v_yv_y^*\,dy,\qquad Z_w=\mathrm{Tr}A_w,\qquad C_w=A_w/Z_w.
\]
For \(0<p\le1\), the following are equivalent.

1. \(\mathrm{Tr}(A_w^2)\ge p Z_w^2\) for **every** such \(w\).
2. There exists one self-adjoint Hilbert–Schmidt operator \(H\) such that
\[
 \int\min(l\,d_H,u\,d_H)\ge0,\qquad
 d_H(y)=2\langle v_y,Hv_y\rangle-(\|H\|_{\rm HS}^2+p)\|v_y\|^2.
\]
One can take \(H\ge0,\ \|H\|_{\rm HS}\le1\). The endpoint integral is concave in \(H\), as the infimum over \(w\) of concave functions. A proposed finite-rank witness works even in infinite dimension.

## Why it works

CHECKED. The integral defining \(A_w\) converges in trace norm. Use the real Hilbert space of self-adjoint Hilbert–Schmidt operators. For fixed \(H\),
\[
 \int w d_H=Z_w(2\langle H,C_w\rangle_{\rm HS}-\|H\|_{\rm HS}^2-p)
 =Z_w(\|C_w\|_{\rm HS}^2-p-\|C_w-H\|_{\rm HS}^2).
\]
The integral's infimum over \(w\) is obtained by choosing the worse endpoint for each signed score. This proves sufficiency.

The normalized states form a convex set. To mix states of masses \(a,b\) in proportions \(r:s\), mix their original weights in proportions \(rb:sa\). Take the norm closure and let \(H\) be its closest point to zero. Existence follows from the parallelogram identity, which makes any minimizing sequence Cauchy by testing its midpoints. Positivity and the upper norm bound pass to this limit. Testing the segment toward each \(C_w\) gives \(\langle H,C_w\rangle_{\rm HS}\ge\|H\|_{\rm HS}^2\). If 1 holds, \(\|H\|_{\rm HS}^2\ge p\), so the integral is nonnegative for all \(w\). This proves necessity without selecting a minimizing weight.

CHECKED practical test. Choose \(H=C_l\), put \(P_l=\mathrm{Tr}(C_l^2)\), and compute \(\langle v_y,Hv_y\rangle=Z_l^{-1}\int l(z)|\langle v_y,v_z\rangle|^2\,dz\). This particular witness succeeds precisely when
\[
 (P_l-p)Z_l\ \ge\ \int (u-l)(-d_{C_l})_+ .
\]
Only the adverse part of the excess weight is charged. More generally a trial \(H\) can come from an independently tractable reference slab.

## Limits

CHECKED. Directly minimizing the ratio at corners is unsound. Two orthogonal unit columns with weights \((r,2)\), \(1\le r\le4\), have purity \(5/9\) at either endpoint and \(1/2\) at \(r=2\). Linearize first. The theorem concerns full order intervals with known column directions. For a smaller correlated set it remains sufficient. Relative changes of direction require an additional estimate. Finding \(H\) can still be as hard as estimating the original operator.

[Lean algebra](../work/2026-12-26/b20/Global.lean) and log check the cleared mixture identity, the supporting inequality from homogeneous optimality, the squared-distance implication and example arithmetic. [Endpoint proof](../work/2026-12-26/b20/Affinity.lean) covers finite columns. The Hilbert space, integration and closure steps are by hand.

## Tried on

- Yang–Mills (2026-12-26), CHECKED reduction, open input. For \(X_j=KK^*\) with \(K(x,y)=\sqrt{w(y)}v_y(x)\), take \(p=1500/1501\) for every rectangular doubling. Then \(\Phi\le15\log(1501/1500)\le1/100\). Test a proposed \(H\) against two far-face classes of opposite signs in \(d_H\). One genuine admissible mixture below \(p\) defeats the robust assertion. Failure of a single \(H\) only rejects that witness.
- CHECKED example (2026-12-26). Take columns \(e_1,e_2\) with weights \(4096\le r\le8192,\ 1/2\le z\le1\). The two nonzero rows are orthogonal, so [pairwise affinity](common-weight-affinity.md) cannot certify any positive uniform overlap. For \(H=e_1e_1^*\) and \(p=1500/1501\), the integrated score times 1501 is \(r-3001z\ge1095\). The full test succeeds.
