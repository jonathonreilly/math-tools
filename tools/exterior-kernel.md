---
name: Detecting product-free ranges by exterior duality
does: Turns singular outputs in quadratic general position into a positive Choi matrix whose range has no nonzero simple tensor.
use_when: A matrix pencil has many rank drops and one nonsingular output, and the factors must stay completely positive under transpose.
kind: construction
field: Tensor geometry and quantum information
status: proved
checked: CHECKED by Codex for wedge pairing and transpose placement. Lean checked the example's mixed Gram blocks, base block and counting inequality only. General position remains a paper input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entanglement-with-zero-distillable-secret-key-in-local-dimension-ten-September-27-2026/paper.pdf §§6–8, tensor criterion and pencil
found: 2026-12-28
---

## Statement

PROVED for 20 directions. CHECKED by the same count for 19. Write \(P_x=xx^*\) and call a linear map PPT when it and its output transpose are completely positive. Let \(L:M_4(\mathbb C)\to M_4(\mathbb C)\) be PPT. Suppose \(L(P_y)>0\) for some \(y\), and for a set of at least 19 distinct projective points \(x\), \(L(P_x)\) is singular and no nonzero homogeneous quadratic vanishes on ten of the points. Then there are PPT maps \(\Phi_1,\Phi_2:M_{10}\to M_{10}\) for which the unnormalized Choi matrix \(Z=\sum_{ij}E_{ij}\otimes\Phi_2\Phi_1(E_{ij})\) is nonzero and its range contains no nonzero product vector.

## Why it works

Take the real orthonormal symmetric and alternating inclusions \(U:\mathbb C^{10}\to(\mathbb C^4)^{\otimes2}\) and \(V:\mathbb C^6\to(\mathbb C^4)^{\otimes2}\) using the normalized sums and differences of coordinate tensors. Let \(K\) send an ordered exterior pair to its increasing complement with the orientation sign. Write \(S(A)=V^*(L\otimes L)(UAU^*)V,\ R(A)=KS(A)^TK^*\). For the real coordinate inclusion \(E:\mathbb C^6\hookrightarrow\mathbb C^{10}\), use
\[
 \Phi_1(A)=ES(A^T)E^*,\qquad \Phi_2(B)=R^\dagger(E^*BE).
\]
Tensor products, adjoints and completely positive pre- and post-compressions preserve PPT. Input transpose is allowed by simultaneous transposition of Kraus operators. The Choi transpose cancels the one in \(\Phi_1\), giving \(\operatorname{tr}[(a\otimes b)Z]=\operatorname{tr}(R(b)S(a))\) for Hermitian \(a,b\).

For \(\hat x=U^*(x\otimes x)\), the two output ranges at \(P_{\hat x}\) are \(\wedge^2 W\) and \(K\overline{\wedge^2 W}\), \(W=\operatorname{ran}L(P_x)\). The pairing \(\langle K\bar w,u\rangle\) is the volume coefficient of \(w\wedge u\), zero if \(\dim W<4\). Positivity puts \(\hat x\otimes\hat x\) in the kernel, while \(y\) witnesses nonzero trace pairing. A product in the range would force the zeros of two nonzero quadratics to cover all points. They cover at most 18.

## Limits

Complex conjugation in the exterior pairing matters. Fewer points can fail the count. In the paper \(L(E_{ij})=M_i^TM_j\) with real six-by-four blocks. [Pencil.lean](../work/Pencil.lean) checks \(M_i^TM_j=M_j^TM_i,\ M_0^TM_0=36I\) by kernel reduction and the count separately. These give block symmetry and a full-rank witness. The [general-position test](orbit-minors.md) has a separate modular diagnostic. It is outside that kernel check.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Excluding exact product vectors does not bound a transfer trace. The first quantitative test would be a uniform positive minimum angle to products under refinement.
- Minimum dimension for failure of the PPT square conjecture — ARGUED, open at the level of this test. Search for a smaller representation of the same product-exclusion constraints.
