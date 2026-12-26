---
name: Common resolvent purification with measurement recovery
does: Lift finitely many positive effects into one space with squared errors paid by an operator entropy difference.
use_when: Local conditioning changes the inner product and all refined outcome probabilities must survive the comparison.
kind: comparison
field: Operator inequalities
status: proved
checked: Codex verified the resolvent identity, common kernel, measurement pullback and finite-span compression by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Threshold-parallel-repetition-for-finite-dimensional-entangled-games-September-25-2026/paper.pdf §3, resolvents and measurements, §4.3, mixed exposure
found: 2026-12-22
---

## Statement

**CITED and PROVED** in §3, credited there to an earlier construction. Let \(A_j\) be positive contractions on a finite-dimensional Hilbert space \(\mathcal H\), \(q_j>0,\sum q_j=1,\ B=\sum q_j A_j,\ f(t)=t\log t,\ f(0)=0\). Put \(F_T h(s)=T(T+sI)^{-1}h\) in \(L^2((0,\infty),ds;\mathcal H)\). Then \(F_T^*F_T=T\) and
\[
 \sum q_j(F_{A_j}-F_B)^*(F_{A_j}-F_B)
 \preceq \sum q_j f(A_j)-f(B).
\]
For \(n\) such maps, the joint span of their images has dimension at most \(n\dim\mathcal H\) and preserves all cross products. Every finite nonempty decomposition \(T=\sum_a G_a,\ G_a\ge0\) lifts to a positive operator valued measurement \(\sum_a M_a=I\) with \(F_T^*M_aF_T=G_a\).

## Why it works

**CHECKED.** The scalar integral of \(t^2/(t+s)^2\) is \(t\). Remove the common kernel of \(B\) and use \(f(t)=\int_0^\infty(t/(1+s)-t/(t+s))\,ds\). With \(D=A_j-B,\ R_T=(T+sI)^{-1}\), the first-order terms vanish on averaging. The entropy integrand is the average of \(sR_B D R_{A_j} D R_B\). The distance integrand replaces \(R_{A_j}\) by \(s R_{A_j}^2\preceq R_{A_j}\). For recovery set \(V=F_T T^{-1/2}\) on the support, zero on the kernel. Use \(VT^{-1/2}G_aT^{-1/2}V^*\) and add \(I-VV^*\) to one outcome.

**PROVED** application in §4. Reveal left questions before an index and right questions after it. Replacing one right question by its left counterpart creates two Jensen differences in opposite directions. For tested success mass \(p\) and at most \(D\) answer pairs, the two weighted entropy potentials lie between \(-p\log(D/p)\) and zero. Telescope *before* normalizing the vectors. The two squared errors together cost at most \(2p\log(D/p)\) over all exposed indices.

## Limits

**ARGUED.** The common range matters. Compressing effects separately destroys cross products. The exposure argument uses product question pairs across coordinates, exact conditional averaging and a success mask independent of the fresh pair. I did not independently reconstruct the full strategy reduction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Test positive boundary effects from finite spin truncations under a common exterior average. Compute the entropy difference for a single reveal first. Abandon direct summation if its total scales with area in cutoff units. Positivity alone also holds for abelian models.
- **ARGUED · Multipartite parallel repetition (2026-12-22), untested.** Look for an exposure order retaining the conditional product law required by the measurement pullback.
