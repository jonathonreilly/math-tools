---
name: Proving homology statements for a family of unknown differentials
does: Certify zero maps, injections and vanishings without choosing a completion of an affine system of possible differentials.
use_when: Product rules constrain a differential but large parameter spaces and unknown square-zero relations remain.
kind: computation-to-proof
field: Homological algebra and stable homotopy
status: proved
checked: Codex checked the soundness of the inclusions, factorization test and a stricter certificate by hand. Large source matrices were not regenerated.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§7.2–7.3, 7.5 and Appendix A.5–A.7, affine systems and universal subspaces
found: 2026-12-22
---

## Statement

**PROVED.** On finite-dimensional graded slots over a field let the actual square-zero maps be in an affine family \(A(u)=A_0+\sum_{i=1}^r u_iA_i\) on each arrow. Allow arbitrary shared parameters and further constraints. Compute
\[
 K^-=\bigcap_{i\ge0}\ker A_i,\quad K^+=A_0^{-1}\big(\sum_{i>0}\operatorname{im}A_i\big),\qquad
 I^-=A_0\big(\bigcap_{i>0}\ker A_i\big),\quad I^+=\sum_{i\ge0}\operatorname{im}A_i .
\]
Use the outgoing arrow for \(K\), incoming for \(I\). At any slot, cycles lie between \(K^-\) and \(K^+\), boundaries between \(I^-\) and \(I^+\), inclusively. An unavailable arrow gets zero lower and full upper bounds unless independently known zero. For a fixed map \(T:p\to q\) inducing a map on the actual homologies,
\[
 TK_p^+\subseteq I_q^-\ \Longrightarrow\ H(T)=0,\qquad
 K_p^+\cap T^{-1}I_q^+\subseteq I_p^-\ \Longrightarrow\ H(T)\ \text{injective}.
\]
Taking the identity gives vanishing from the first test.

## Why it works

**CHECKED.** Every kernel vector has \(A_0x=-\sum_{i>0}u_i A_ix\). Every vector killed by all variable parts has the same image at every parameter. The other two inclusions follow by linearity. Both tests reduce to checking whether adjoining columns to a span increases its rank.

**PROVED** refinement. First impose known values and signed Leibniz equations only on complete squares of slots. Substitute the affine solution into each complete pair of successive arrows, set their composition to zero and eliminate rows with quadratic monomials first. Rows with only affine terms survive as necessary constraints. Reparametrize and repeat. Every new independent constraint drops dimension, and the true differential survives every pass. In §7 over \(\mathbb F_3\), 265 parameters lose 38, then 1, then 0. The remaining 226 suffice to prove that multiplication by \(v_1\) from \((10,328)\) to \((10,332)\) vanishes on \(E_6\), among other tests. These are paper calculations.

**CHECKED — additional certificate.** Preserve correlations if the independent bounds fail. For outgoing \(D_p(u)\), incoming \(A_q(u)\), and scalar residual equations \(R_j(u)=0\), seek
\[
 T=A_q(u)U(u)+V(u)D_p(u)+\sum_j R_j(u)W_j(u).
\]
With polynomial matrix degrees bounded in advance, equality of coefficients is linear in the unknown witness matrices. Evaluation on cycles gives boundaries. For example take consecutive scalar maps \(u,1-u\) with \(u(1-u)=0\). At the middle slot \(K^+\) is full and \(I^-=0\), yet \(T=1=u+(1-u)\) certifies vanishing with constant witnesses. The same proof works modulo a small error for norm estimates on orthogonal compressions.

## Limits

This is sufficient only. Affine completion may include maps with nonzero square. Failing either test says nothing. A rank calculation for a single convenient point may give the wrong answer. The thousands of cochain coordinates, comparison maps and reported ranks in the appendix have not been certified here.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth a finite test.** Let \(D\) collect local differences from gauge invariance and \(P\) project onto \(\ker D\). Seek a bounded-complexity identity for a half-time transfer minus a rank-one map as \(D^*U+VD+E\). Compression kills both exact terms. Test the Hilbert–Schmidt remainder against the second physical singular value before looking for local witnesses. Allowing arbitrary witnesses simply repackages the original problem. See the coverage calculation.
- **ARGUED — unresolved Adams differentials (2026-12-22), untested beyond the source.** Prioritize a single needed homology map. Keep the indeterminacy of all adjacent arrows and reject the proposed certificate immediately if a consistent square-zero specialization gives a nonzero induced map.
