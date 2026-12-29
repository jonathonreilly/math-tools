---
name: Transfer purity from conditional roots on one boundary
does: Separate the cost of charged sectors, changes between boundary classes and variation hidden inside each class.
use_when: A transfer kernel can be sampled from one end but small errors in Hilbert–Schmidt norm may hide a large trace.
kind: decay-and-gaps
field: Transfer operators and semidefinite averaging
status: conditional
checked: CHECKED by Codex by hand. Lean checks scalar averaging, calibration, telescoping and numerical thresholds in work/Seam.lean. No Wilson bound is proved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §4 motivates the common matrix factor. This note is a separate derivation, with the transfer application using the team skeleton r1, S1a and S10–12.
found: 2026-12-26
---

## Statement

CHECKED · Let \(K\ne0\) be a Hilbert–Schmidt kernel between separable \(L^2\) spaces. Set \(B=K^*K/\|K\|_{HS}^2\). Suppose \(B\) is block diagonal for a finite orthogonal decomposition including a selected sector 0 of weight \(1-q=\operatorname{Tr}P_0 B>0\). One may take only sector 0. Write \(\delta=1-\operatorname{Tr}B^2\).

Use \(K_0=KP_0\). Sample a row \(x\) with density \(\|K_0(x,\cdot)\|^2/\|K_0\|_{HS}^2\) relative to the output measure. Let \(v_x\) be its conjugate normalized to a unit column, \(P_x=v_xv_x^*\), and \(c\) any finite-valued observation of \(x\). Omit null cells. Set
\[
 A_c=\mathbb E(P_x\mid c),\quad B_0=\mathbb E A_c,\quad
 h=\mathbb E(1-\operatorname{Tr} A_c^2),\quad
 t=1-\operatorname{Tr}\!\left[(\mathbb E\sqrt{A_c})^2\right] .
\]
Here the last trace is taken **after squaring the operator**. All expectations use the selected-sector row law. Set \(\delta_0=1-\operatorname{Tr}B_0^2\). Then
\[
 \max(h,t)\le\delta_0\le h+2t-t^2,\qquad
 2q(1-q)+(1-q)^2\delta_0\le\delta\le
 2q-q^2+(1-q)^2\delta_0 .
\]
In particular \(2q+h+2t-t^2\le1/1501\) implies \(-\log(1-\delta)\le1/1500\). Either bound holds at arbitrary rank. No positivity of the kernel entries is needed.

## Why it works

CHECKED · Integration gives \(B_0=P_0BP_0/(1-q)\). Charge all other blocks their squared weights times their within-block purities. This contribution is between zero and \(q^2\). The Hilbert–Schmidt variance decomposition of the unit projectors gives
\[
 \delta_0=h+V,\qquad V=\tfrac12\mathbb E_{c,c'}\|A_c-A_{c'}\|_{HS}^2
\]
for independent cells. Put \(U=\mathbb E\sqrt{A_c}\). The trace of the [root variance](root-lift.md) \(B_0-U^2\) is \(t\). Since \(0\preceq A_c\preceq I\), \(U\succeq B_0\) and \(\operatorname{Tr}[(U-B_0)(U+B_0)]\ge0\), giving \(t\le\delta_0\). This uses the trace of a product, without assuming that squaring preserves matrix order.

For trace-one positive operators \(A,A'\), let \(X=\sqrt A,\ Y=\sqrt{A'}\), \(s=\operatorname{Tr}(XY)\in[0,1]\). The traceless difference has positive and negative parts of equal trace, so its squared Hilbert–Schmidt norm is at most half its squared trace norm. Factor it as the average of \((X-Y)(X+Y)\) and \((X+Y)(X-Y)\). The trace norm is at most \(\|X-Y\|_{HS}\|X+Y\|_{HS}=2\sqrt{1-s^2}\) by Schatten Cauchy–Schwarz. Thus \(V\le\mathbb E(1-s^2)\le1-(\mathbb E s)^2=2t-t^2\). This proof also works for trace-class densities on infinite-dimensional separable spaces. Finally \(-\log(1-\delta)\le\delta/(1-\delta)\).

**One way to estimate the hidden term.** Assume each conditional row law satisfies a Poincaré inequality of constant \(C_c\) in the unobserved directions with differentiable unit rows in its form domain. Applying it componentwise to \(P_x\) gives
\[
 h\le 2\,\mathbb E C_c\sum_j\|(I-P_x)\partial_j v_x\|^2 .
\]
Indeed the derivative of \(vv^*\) loses the parallel phase and the two remaining rank-one summands are Hilbert–Schmidt orthogonal. For smooth positive real rows with \(r_x(y)=|v_x(y)|^2\), the right side is \(\tfrac12\mathbb E_{x,y\mid x} C_c\sum_j|\partial_j\log r_x(y)|^2\), where \(y\) uses density \(r_x\). This tests a normalized score, subtracting the row normalization before squaring. Neither the conditional inequalities nor a small score are automatic.

**Two lower tests on the shorter period.** CHECKED · Suppose a finite group of commuting unitary involutions \(S_g\) commutes with \(B\). Set \(a_g=\operatorname{Tr}(S_g B)\) and let \(w_\chi\) be the trace masses of the simultaneous character spaces. Then
\[
 \delta=1-\mathbb E_g a_g^2+\sum_{\chi:w_\chi>0}w_\chi^2\delta_\chi,
\]
where \(g\) is uniform and \(\delta_\chi\) is the impurity after normalizing that block. Indeed \(a_g=\sum_\chi\chi(g)w_\chi\), so discrete Parseval gives the first term and orthogonal blocks give the second. If the twisted traces are nonnegative, \(a_g^2\le a_g\), hence \(\delta\ge1-\mathbb E_g a_g=q\) for the invariant sector. Even restricting to one involution gives \(\delta\ge(1-a_g^2)/2\) without any sign assumption.

For a self-adjoint contraction \(O\) at the other end, put \(m(x)=\langle v_x,Ov_x\rangle\). Then \(\mathbb E_c\operatorname{Var}(m\mid c)\le2h\). In each cell take two independent rows. The difference of their projectors has trace norm \(2\sqrt{1-|\langle v_x,v_{x'}\rangle|^2}\) by diagonalizing on their span. Pairing with \(O\), squaring, averaging and dividing by two yields the test. A bounded real multiplication operator uses only conditional means under the row density. A small variance for one such observable is insufficient for an upper bound.

## Limits

CHECKED · For the strictly positive \(k\times k\) kernel \(K=I+\mathbf1\mathbf1^\top/k\) take one sector and reveal the full row index. Then \(h=0,\ U=B,\ \operatorname{Tr}B^2=(k+15)/(k+3)^2\), by eigenvalues 2 and 1 of \(K\). The root variance \(B-B^2\) tends to zero in Hilbert–Schmidt norm while its trace tends to one. A bound on the norm alone fails even for positive definite matrices. With just one label \(t=0\) but \(h=\delta_0\). The method differs from the library's two-end scalar observation in coarse-transfer-loss. It retains a full operator at the unseen end.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. For each rectangular doubling take \(K=T^{D/2}\) for even \(D\), or any Hilbert–Schmidt factor of \(T^D\) for a positive transfer \(T\). The score interpretation assumes an actual positive kernel. Use the same coupling. With commuting electric center symmetries choose \(P_0\) the average of their unitary actions. Its weight is the average of the corresponding twisted-to-untwisted traces by linearity. No sector projection is needed if the full kernel is easier. A finite partition by gauge-invariant slice features is admissible. Test a lower bound on \(2q(1-q)+(1-q)^2\max(h,t)\) against the relevant log weight before bounding derivatives. The scale-uniform SU(2) inputs are missing. See [the four-box test](../coverage.md#the-yangmills-test).
- Quantum purity estimation (2026-12-26) · ARGUED, untested. For a labeled mixture of pure states compare the root affinity of conditional densities with the variance of the label means. A single class of nearly orthogonal hidden states rules out ignoring \(h\).
