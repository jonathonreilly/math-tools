---
name: Conditional commutator loss as a test of boundary compression
does: Detect information lost in a transfer projection by measuring the change in commutators of two conditional loop samples.
use_when: A gauge-invariant boundary summary may hide relative color orientations.
kind: decay-and-gaps
field: Lattice gauge theory
status: conditional
checked: CHECKED by Codex by quaternion multiplication, conditional variance and a two-state sharpness test, with integer-scaled identities in Lean 4.33.1
source: https://mathpreprints.org/BPQZX.NZQVC/ v1 §§2.1–2.4 pp. 8–18 for the purity method only. Derived test here using coarse-transfer-loss.md
found: 2026-12-26
---

## Statement

**CHECKED** new conditional test. Let a probability law \(J\) on two standard Borel spaces have density \(k^2\) relative to its product of marginals \(P=\mu\otimes\nu\), with \(k\ge0\). Endpoints are \(X,Y\). Observe \(A(X),B(Y)\). Put \(\mathcal F=\sigma(A,B)\), \(\mathcal G=\sigma(X,B)\) and
\[
 t=E_P\operatorname{Var}_P(k\mid\mathcal F),\qquad
 R=\operatorname{Tr}((k^*k)^2)
\]
for the integral operator from \(L^2(\nu)\) to \(L^2(\mu)\). Let \(q(Y)=(s,v)\) be a unit quaternion in a **specified common frame**, with \(|v|^2\) determined by \(B\). For \(\mathcal H=\mathcal F,\mathcal G\), sample \(q_1,q_2\) independently from the conditional law under \(J\) given \(\mathcal H\), and average also over the conditioning data. Set
\[
 C_{\mathcal H}=E[1-\tfrac12\operatorname{ReTr}(q_1q_2q_1^{-1}q_2^{-1})],\qquad
 S_{\mathcal H}=E_J[vv^T\mid\mathcal H].
\]
Then
\[
 0\le C_{\mathcal F}-C_{\mathcal G}
 =2E_J\|S_{\mathcal G}-S_{\mathcal F}\|_F^2
 \le4t\le8(1-R).
\]
The Frobenius norm counts both off-diagonal entries.

## Why it works

**CHECKED.** Right multiplication by a unit quaternion is isometric. The squared distance of the commutator from one is the squared distance between \(q_1q_2\) and \(q_2q_1\), namely \(4|v_1\times v_2|^2\). The cost is half that. Conditional independence gives \(C_{\mathcal H}=2E_J[(\mathrm{tr}S_{\mathcal H})^2-\mathrm{tr}(S_{\mathcal H}^2)]\). Both traces in the first square are the same observed scalar. Orthogonality of successive conditional expectations proves the identity.

For the upper bound, replace the best predictor \(S_{\mathcal F}\) of \(S_{\mathcal G}\) by \(M(B)=E_\nu[vv^T\mid B]\). For fixed \(X,B\) write \(b^2=E_P[k^2\mid X,B]\), \(a=E_P[k\mid X,B]\). Relative to the law of \(Y\) given \(B\) under \(\nu\), the conditional likelihood under \(J\) is \(k^2/b^2\) on \(b>0\). Its total variation distance from the reference is at most \(\sqrt{1-a^2/b^2}\), by factoring the density difference into a sum and difference of square roots and using Cauchy–Schwarz. The range of \(vv^T\) has diameter at most \(\sqrt2\), since two such matrices have nonnegative trace pairing and norms at most one. The difference of means is bounded by diameter times total variation, by separating the common mass. Therefore
\[
 E_J\|S_{\mathcal G}-M(B)\|_F^2\le 2 E_P(b^2-a^2)\le 2t .
\]
Here \(b^2\) is the density of the conditioning data and the last inequality uses nesting. Apply the [transfer comparison](coarse-transfer-loss.md) for the last bound.

**CHECKED** in [Axis.lean](../work/2026-12-26/b15/Axis.lean) are the integer-scaled commutator polynomial, the centered matrix-square identity, the parallel-axis cancellation and the two-state slack. Conditional expectation, disintegration and the variation bound are hand arguments.

## Limits

Without the observed length, the trace-squared difference has the opposite sign to the matrix variance. Using independent arbitrary frames can make the statistic gauge-dependent or wash it out completely. A central sign flip is invisible. Small loss does not bound the remaining trace. No paper in this list proves the Wilson input.

**CHECKED example.** On uniform signs take \(k^2=1+\rho XY\), \(0\le\rho\le1\), trivial observations, and pure quaternions \(i,j\) according to \(Y\). Then \(S_{\mathcal F}=\mathrm{diag}(1/2,1/2,0)\) and \(S_{\mathcal G}\) adds \(\mathrm{diag}(\rho X/2,-\rho X/2,0)\). The loss is \(\rho^2\), \(t=(1-\sqrt{1-\rho^2})/2\) and \(R=1-\rho^2/2\) by averaging squared row overlaps. In fact \(4t-\rho^2=(1-\sqrt{1-\rho^2})^2\). The coefficient four on \(t\) cannot be reduced uniformly as \(\rho\downarrow0\).

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Use the opposite-slice law on a periodic rectangle. Express a loop in a frame built from two other noncollinear based loops on its own slice by Gram–Schmidt and oriented cross product. Simultaneous conjugation then cancels. Assign the identity on degenerate frames and include that flag and the loop trace in \(B\). A loss above \(4/10507\) kills the equal-budget test for these observations. In a fixed abelian subgroup all commutators are trivial. Conversely an unseen center bit can give zero loss with two equally weighted sectors, so this is only a rejection test.
