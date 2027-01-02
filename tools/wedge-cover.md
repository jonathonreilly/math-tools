---
name: Transfer purity from overlapping projections on eigenvector pairs
does: Bound the full trace defect by compressed defects even when the projections miss a nonzero alternating tensor.
use_when: Several compressions are tractable but no single trial space controls the discarded spectrum.
kind: decay-and-gaps
field: Operator theory and lattice gauge theory
status: conditional
checked: Codex derived the operator argument by hand. Lean checked the polynomial identity and rational budget arithmetic in work/Checks.lean.
source: https://arxiv.org/pdf/2612.36602v1 Appendix A p. 5 for fractional coverage, https://arxiv.org/pdf/2612.36619v1 §2.2 p. 5 for positive minor sums. The transfer bound is derived here.
found: 2026-12-28
---

## Statement

CHECKED by hand. Let \(A\ne0\) be positive trace class on a separable complex Hilbert space \(H\). Put \(S=\operatorname{Tr} A,\ D(A)=S^2-\operatorname{Tr}(A^2)\). For bounded orthogonal projections \(P_i\) with probability weights \(\lambda_i\), suppose for every orthonormal \(u,v\)
\[
 \sum_i\lambda_i \big(\|P_i u\|^2\|P_i v\|^2-|\langle P_i u,P_i v\rangle|^2\big)\ge c>0.
\]
Then, writing \(A_i=P_i A P_i\),
\[
 D(A)\le c^{-1}\sum_i\lambda_i D(A_i).
\]
If \(D(A_i)\le\epsilon(\operatorname{Tr}A_i)^2\) for every \(i\), and \(\sum_i\lambda_i P_i=qI\), the relative defect \(D(A)/S^2\) is at most \(q\epsilon/c\). One may replace \(q\) by \(\sum_i\lambda_i(\operatorname{Tr}A_i/S)^2\). No commutation with \(A\) is required.

**Eight explicit projections.** On \(H=\mathbb C^4\otimes K\) take equal weights and project in the first factor onto each of
\[
 13,\ 14,\ 23,\ 24,\qquad
 \operatorname{span}(e_1\pm e_3,e_2\mp e_4),\qquad
 \operatorname{span}(e_1\pm e_4,e_2\pm e_3)
\]
with linked signs, where \(13\) means the \(e_1,e_3\) plane. Here \(q=1/2,\ c=1/16\) works for every multiplicity space \(K\). In particular \(D(A)\le 2\sum_i D(A_i)\).

**Shorter steps, with no uncompressed normalizer.** CHECKED let \(B\) be positive compact, \(m\ge1\) real, \(A=B^m\) nonzero trace class. Assume both the pair bound and \(\sum_i\lambda_iP_i=qI\). Form \(C_i=P_i B P_i\) and
\[
 R_{\rm loc}=\frac{\sum_i\lambda_i D(C_i^m)}{\sum_i\lambda_i\operatorname{Tr}(C_i^{2m})}.
 \qquad q^{2m-1}R_{\rm loc}\le
 \frac{D(A)}{\operatorname{Tr} A^2}\le \frac{q}{c^m}R_{\rm loc}.
\]
These compressions can be made before taking the power. They need not commute with \(B\).

## Why it works

In an eigenbasis with weights \(a_j\), expand a compressed defect as twice the sum over \(j<k\) of \(a_j a_k\) times the displayed projected area squared. This is the Gram determinant formula, and all summands are nonnegative. Also \(\operatorname{Tr}A_i\le S\). This proves both bounds. It suffices to test **simple** wedges.

For the power version let \(L\ge0\) be compact with eigenpairs \((b_j,w_j)\), \(P\) a projection and \(p\ge1\). Scalar Jensen in two different bases gives
\[
 \sum_j b_j^p\langle w_j,Pw_j\rangle^p
 \le\operatorname{Tr}(PLP)^p
 \le\sum_j b_j^p\langle w_j,Pw_j\rangle .
\]
For the left side use the diagonal of \(L^{1/2}PL^{1/2}\), which has the same positive eigenvalues as \(PLP\). For the right side use eigenvectors of \(PLP\) in the range of \(P\), comparing powers of expectations with expectations of powers. All sums are nonnegative. For the denominator take \(L=B,p=2m\) and average. Jensen again bounds its ratio to the full trace between \(q^{2m}\) and \(q\). For the numerator take \(L=\bigwedge^2 B,p=m\), project by \(\bigwedge^2 P_i\), and multiply by two. In the simple eigenbasis the averaged diagonal weights are at least \(c\) and at most \(q\) since \(P_i\otimes P_i\le P_i\otimes I\). The bounds are now \(c^m,q\). Dividing proves the stated comparison. This uses scalar convexity only, including for \(p>2\).

For the eight planes take a normalized antisymmetrization \((u\otimes v-v\otimes u)/\sqrt2\). Fix any ordered pair of basis indices in the two copies of \(K\). Its remaining coefficients form a \(4\times4\) complex matrix \(X\) of rank at most two, a difference of two outer products. Each contribution is \(\|P_i X P_i^T\|_F^2\) on the four coordinates. The four coordinate projections count every entry at least once except \(x,y,z,t=X_{12},X_{21},X_{34},X_{43}\). In the other four planes take just the off-diagonal entries in normalized bases. Summing opposite signs cancels cross terms and leaves at least
\[
 \tfrac12\left(|x-z|^2+|y-t|^2+|x+t|^2+|y+z|^2\right)
 = |x|^2+|y|^2+|z|^2+|t|^2-\tfrac14|x-y+z-t|^2+\tfrac14|x-y-z+t|^2.
\]
The negative term is the squared overlap with the unit Frobenius matrix \(J=(E_{12}-E_{21}+E_{34}-E_{43})/2\). Since \(JJ^*=I/4\), projecting \(J\) onto the column space of \(X\) leaves squared norm at most \(2/4\). Cauchy gives a total at least \(\|X\|_F^2/2\). Sum over multiplicity indices and divide by eight. Each complementary pair of planes sums to identity. The alternating matrix \(J\) itself is killed by every compression, so an argument requiring a positive lower bound on the entire exterior square would fail here.

## Limits

CHECKED sharpness of the pair constant. For \(K=\mathbb C\) choose \(u=(e_1+e_3)/\sqrt2,\ v=(e_2+e_4)/\sqrt2\). Only planes \(14,23\) see area, each with squared area \(1/4\). Thus the mean equals \(1/16\), and the first defect inequality is an equality on \(A=uu^*+vv^*\). The four coordinate planes alone miss \(e_1\wedge e_2\). The library's odd-slab test uses one finite-rank space and short uncompressed traces. The source papers do not state the trace estimates.

CHECKED for \(A=\mathrm{diag}(1,t,0,0)\) only the tilted planes detect the pair. Each has nonzero compressed eigenvalues \(1/2,t/2\) for \(t>0\). The uniform test below passes at \(t=1/24016\) and fails at \(t=1\), where the actual purity is \(1/2\). [Lean](../work/2026-12-23/b12/Checks.lean) verifies the real polynomial identities (apply separately to real and imaginary parts) and denominator-cleared arithmetic. The rank argument and Hilbert space sums are hand checks.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED open. At each of the four successive axis doublings use \(A=T^D\) in the direction being doubled, with the other three sides held at their current lengths. It suffices on each shape to show \(3002\sum_i D(A_i)\le S^2\). Uniform compressed relative defects at most \(1/12008\) suffice, or \(1/6004\) if all compressed traces equal \(S/2\). Then \(D(A)/S^2\le1/1501\), and the log ratio is at most \(\log(1+1/1500)\le1/1500\). The four weights \(8,4,2,1\) sum to 15.
- CHECKED alternative for even \(D\) — take \(B=T^{D/2},m=2\). Then \(R_{\rm loc}/8\le D(A)/\operatorname{Tr}A^2\le128R_{\rm loc}\). Thus \(192000R_{\rm loc}\le1\) per shape suffices. If \(R_{\rm loc}>8(e^{1/(100w)}-1)\) on a shape of weight \(w\), that box fails. Keep \(m\) bounded, since \(16^m/2\) grows exponentially. The upper test is stronger than the desired seed, and could still be as hard to verify.
- CHECKED SU(2) experiment — use the four equal Haar intervals of the cosine between two based loop axes. [Slice swaps](slice-swaps.md) constructs the chart and shows that all eight compressed purities differ from full purity by a vanishing amount for long loops in the stated scaling, for \(m=1,2\). This rules out a gain from the choice of sectors alone. The one-link density comparison also fails.
