---
name: Trace purity from opposite slices at tripled time
does: Bound the doubled trace defect by summing changes of normalized half-period kernels between time lengths t and 3t.
use_when: A common spatial box admits positive transfer kernels and one can control the change of opposite-slice laws more easily than their independence.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Codex derived this application. Lean 4.37.1 verified the finite tail bounds, clipped drift, threshold implication and scalar budget under the displayed premises. The Wilson inequality remains open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part III §§8.2, 9.2 for overlap variance | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Interior-C1alpha-Estimates-for-Infinity-Harmonic-Functions-October-4-2026/interior-c1-infinity-harmonic.pdf §§6–7 for the drift idea. New derivation here, Lean in ../work/Checks.lean
found: 2026-12-26
---

## Statement

**CHECKED** This application is my derivation. Neither source states the spectral criterion. Let \(T\) be a nonzero compact, positive semidefinite, self-adjoint operator with simple largest eigenvalue. Fix \(D\ge1\) with \(T^D\) trace class. At \(t=2^jD\) write
\[
 Z_t=\operatorname{Tr}T^t,\quad p_i(t)=\lambda_i^t/Z_t,\quad
 m_t=Z_{2t}/Z_t^2,\quad
 R_t=\frac{Z_t Z_{3t}}{Z_{2t}^2}-1,\quad S_D=\sum_{j\ge0}R_{2^jD}.
\]
List eigenvalues with multiplicity, largest first. For \(0<\alpha<1/2\),
\[
 S_D\le\alpha(1-\alpha)\ \Longrightarrow\
 p_1(D)\ge1-\alpha,\qquad -\log m_D\le -2\log(1-\alpha).
\]
More precisely \(V(p_1(D))\le S_D\) where \(V(p)=1/4\) for \(p\le1/2\) and \(V(p)=p(1-p)\) otherwise.

**CHECKED** To express the cost without spectral projectors, take even \(D\) and real symmetric nonnegative kernels for the half-period powers on a common measure space. Define \(H_t=T^{t/2}/\sqrt{Z_t}\), \(P_t(x,y)=H_t(x,y)^2\) pointwise. These probability densities describe opposite slices on a periodic circle. For their affinity \(a_t=\int\sqrt{P_tP_{3t}}\),
\[
 a_t={Z_{2t}\over\sqrt{Z_t Z_{3t}}},\qquad
 R_t=a_t^{-2}-1=\left\|H_t^3/m_t-H_t\right\|_{\rm HS}^2.
\]
The cube here is operator composition. For strictly positive kernels \(R_t\) is also the variance divided by the square of the mean of \(T^{3t/2}(x,y)/T^{t/2}(x,y)\) under \(P_t\). Alternatively the squared error of fitting \(H_t\) by the best scalar multiple of \(H_{3t}\) is \(1-a_t^2\). All formulas use the **same** spatial box.

## Why it works

**CHECKED** A drift estimate uses the change of a single probability. Suppress \(t\), put \(p=p_1(t)\), \(m=\sum p_i^2\), \(s=\sum p_i^3\), \(q_i=p_i(2t)=p_i^2/m\), \(q=q_1\). Then \(q\ge p\) and
\[
 R_t=s/m^2-1=\sum_{p_i>0}(q_i-p_i)^2/p_i .
\]
Group the top atom against its complement by Cauchy–Schwarz to get \(R_t p(1-p)\ge(q-p)^2\). Squaring the normalized weights gives the extra inequality
\[
 (q-p)-p(1-p)(2q-1)=q\big[p^2+(1-p)^2-m\big]\ge0.
\]
Thus \(R_t\ge(q-p)(2q-1)\), also when \(p=1\). For \(p\ge1/2\) this pays \(V(p)-V(q)=(q-p)(p+q-1)\). For \(p<1/2\le q\) it pays \((q-1/2)^2\). Below the crossing the potential is constant. Clipping rules out the small-\(p\) root of the quadratic inequality.

For any finite horizon \(n\), \(V(p_1(D))\le\sum_{j<n}R_{2^jD}+V(p_1(2^nD))\). At a **fixed cutoff** the last term tends to zero by simplicity and domination by the summable starting spectrum after dividing out the top eigenvalue. Invert \(V\) on its upper branch and use \(m_D\ge p_1(D)^2\). The reverse size check is useful. With \(v=(1-p_1(D))/p_1(D)<1\), \(v_{2t}\le v_t^2\) and \(R_t\le p_1(t)/m_t-1\le v_t\), so \(S_D\le v/(1-v)\). In particular \(S_D\) and \(1-p_1(D)\) are asymptotically equal as \(p_1(D)\to1\).

**CHECKED** Use [overlap variance](overlap-variance.md) to localize the cost. Put \(r_t(x)=\int P_t(x,y)\,dy\) and \(u_t(x,\cdot)=H_t(x,\cdot)/\sqrt{r_t(x)}\) on positive rows, choosing any unit vector on zero rows. Then
\[
 d_t^2=\|H_t-H_{3t}\|_{\rm HS}^2
 =\|\sqrt{r_t}-\sqrt{r_{3t}}\|_2^2
 +\int\sqrt{r_t r_{3t}}\ \|u_t-u_{3t}\|_2^2\,dx .
\]
Both pieces matter. This identity is the Hilbert-space expansion on each row. With \(d_t^2=2(1-a_t)\), the sufficient condition \(\sum_j d_{2^jD}^2\le 1/3004\) implies
\[
 S_D\le (1/3004)(1-1/6008)^{-2}<3000/3001^2.
\]
This version charges only the actual changes of normalized joint laws. No factor for the number of slices or links appears in the comparison.

## Limits

**CHECKED** For the strictly positive two-state kernel with eigenvalues \(1,\rho\) and constant leading vector, \(0<\rho<1\), put \(x=\rho^t\). Then \(R_t=x(1-x)^2/(1+x^2)^2\). As \(\rho\uparrow1\), any fixed number of initial costs tends to zero while \(-\log m_D\to\log2\). A multiple leading eigenvalue is worse. The identity on two states has zero costs forever. A fixed finite list of small discrepancies needs a terminal estimate.

[Lean source](../work/openai/b25/Checks.lean) and successful run cover the finite tail moment inequalities, drift, clipped telescoping and the \(\alpha=1/3001\) implication from moment and endpoint hypotheses. The spectral limit, integrals, log inequality and general parameter are hand proofs. No uniform bound on \(S_D\) for a Wilson family is established.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open. Double the four axes in succession, holding the other three fixed within each test. At one common coupling require \(S_D\le3000/3001^2\) on each of these four shapes. Then each \(-\log m_D\le2/3000\), and weights \(8,4,2,1\) give the required \(1/100\). For an immediate rejection, any measurable event with probability change \(\delta\) between \(P_t,P_{3t}\) satisfies \(\delta^2\le1-a_t^2\) by Cauchy–Schwarz on the two square roots. A change of \(1/54\) already rules out this sufficient budget. Test a spatial winding observable first. A small change of one observable cannot certify the full law. See [the trial](../coverage/openai.md) for the gapless comparison.
- **ARGUED** Finite-volume mixing of reversible chains (2026-12-26), open as an application. Use even powers or a lazy chain. Check simplicity before summing the costs. Persistent phase labels are the first obstruction.
