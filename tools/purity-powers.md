---
name: Sharp purity bound for longer periods
does: Turn one short-period purity bound into the best possible long-period bound for every real time multiplier of at least one.
use_when: A weak estimate on all the modes together is available at a shorter time and the long-time tolerance is stringent.
kind: decay-and-gaps
field: Spectral theory and information theory
status: conditional
checked: CHECKED here by hand for real powers and by Lean 4.37.1 for the finite rational cubic case, comonotone multipliers and the 113/128 test. Application conditional on short-period control.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Posterior-replicas-and-conditional-information-in-Gaussian-regression-September-27-2026/paper.pdf §3 comparison of replica information, motivation only. The spectral result is an independent derivation after testing the midpoint application.
found: 2026-12-22
---

## Statement

CHECKED · Let \(A\ne0\) be a positive semidefinite trace-class operator on a separable Hilbert space, and define
\[
 B(A)=\frac{\operatorname{Tr}A^2}{(\operatorname{Tr}A)^2},\quad
 f(r)=\frac{1+r^2}{(1+r)^2}.
\]
For any \(0\le r\le1\) and any real \(k\ge1\),
\[
 \boxed{\quad B(A)\ge f(r)\ \Longrightarrow\ B(A^k)\ge f(r^k).\quad}
\]
This is sharp for every \(r,k\) by the spectrum \((1,r)\). The threshold \(f(r)\) ranges over \([1/2,1]\). In particular, for \(B=B(A)\ge1/2\), take \(r=(1-\sqrt{2B-1})/(1+\sqrt{2B-1})\). No gap or bound on the rank is assumed. No priority claim.

CHECKED · A rational version convenient for the four-box calculation is
\[
 128\operatorname{Tr} A^2\ge113(\operatorname{Tr} A)^2
 \quad\Longrightarrow\quad
 1500\big((\operatorname{Tr} A^3)^2-\operatorname{Tr} A^6\big)
 \le\operatorname{Tr} A^6 .
\]
Indeed take \(r=1/15,\ k=3\). In particular \(-\log B(A^3)\le1/1500\).

## Why it works

CHECKED · **First proof for all multipliers.** Normalize the eigenvalues to probabilities \(p_i\) and put \(B=\sum_i p_i^2\). Write \(B=\alpha^2+\beta^2\), \(\alpha+\beta=1,\ \alpha\ge\beta\ge0\). Thus \(\beta/\alpha\le r\). If \(B=1\) the assertion is immediate. Otherwise the largest probability \(a\) satisfies \(a\ge B\ge1/2\) and \(B\le a^2+(1-a)^2\). Hence \(a\ge\alpha\), and every remaining probability is at most \(\beta\).

For \(1\le k\le2\) draw the line interpolating \(x^{k-1}\) at \(\beta,\alpha\), using a tangent when they coincide and the constant function for \(k=1\). Every \(p_i\) lies **outside the open interval between the contacts**. Thus concavity puts the curve below the extended line there. Multiply by \(p_i\) and sum. The line contributes exactly the same as for the two-atom law because the first two power sums agree. The convex function \(x^{2k-1}\) reverses the comparison, giving
\[
 \sum_i p_i^k\le\alpha^k+\beta^k,\qquad
 \sum_i p_i^{2k}\ge\alpha^{2k}+\beta^{2k}.
\]
Divide to get \(B(A^k)\ge f((\beta/\alpha)^k)\ge f(r^k)\). For any larger exponent, factor it into a finite product of numbers in \([1,2]\) and apply the same argument successively. Each new lower bound is at least \(1/2\). This argument needs no bound on the number of eigenvalues.

CHECKED · **Independent proof for \(k\ge2\).** Scale the largest eigenvalue to one, remove **one copy**, and list the rest as \(x_i\in[0,1]\). Set \(t=\sum x_i\) and \(p=\sum x_i^2\). Then \(B=(1+p)/(1+t)^2\le1/(1+t)\), so \(t\le1\). Also \(p\le t^2\) gives \(f(t)\ge B\ge f(r)\), hence \(t\le r\) by strict decrease on \([0,1]\).

Put \(u=\sum x_i^k,\ v=\sum x_i^{2k},\ z=r^k,\ y_i=x_i^{k/2}\). Here \(u\le z\le1\). A bound on \(u\) alone would lose the sharp constant. Keep the off-diagonal terms in its square. Since \(k/2\ge1\), \((\sum y_i)^2\le t^k\le z\), whence
\[
 (z-u)^2\ge4\Big(\sum_{i<j}y_i y_j\Big)^2
 \ge4\sum_{i<j}y_i^2 y_j^2=2(u^2-v).
\]
Consequently
\[
 (1+v)(1+z)^2-(1+z^2)(1+u)^2
 =2(z-u)(1-uz)-(u^2-v)(1+z)^2\ge0.
\]
Use \(1-uz\ge z-u\) and \(1+z\le2\). All sums pass by monotone convergence.

CHECKED · The [Lean file](../work/openai/b15/Purity.lean) uses a different proof for cubic powers. Adjoining one tail value \(x\) increases \(t^3-u\) by \(3tx(t+x)\), whose square covers the increase \(4ux^3\) of \(2(u^2-v)\). This proves the comparison for arbitrary finite rational spectra by induction without fractional powers. The kernel checks the general rational threshold, its numerical specialization and the three-state miss. Final log. The real-power proof and the trace interpretation are hand arguments.

CHECKED · A [separate Lean proof](../work/openai/b15/Monotone.lean) with log checks monotonicity for finite rational spectra multiplied by similarly ordered nonnegative factors. If \(x_i,g_i\ge0\) and \((x_i-x_j)(g_i-g_j)\ge0\), set \(Z=\sum x_i,\ P=\sum x_i^2>0,\ R=\sum x_i g_i,\ U=\sum x_i^2 g_i,\ V=\sum x_i^2 g_i^2\). Then
\[
 ZU-PR=\sum_{i<j}x_ix_j(x_i-x_j)(g_i-g_j)\ge0,\qquad U^2\le PV .
\]
It follows that \(PR^2\le VZ^2\), so the purity cannot decrease when \(R>0\). For a later transfer time take \(x_i=\lambda_i^{s}\) and \(g_i=\lambda_i^{D-s}\) for \(D>s\), or all \(g_i=1\) at equality. This derivation does not require \(B\ge1/2\).

## Limits

CHECKED · The threshold \(1/2\) has a spectral meaning. For any specified \(0<B\le1/2\), choose \(n\ge2\) with \(1/(n+1)\le B\le1/n\). The spectrum of \(n\) ones followed by \(x\in[0,1]\) has purity \((n+x^2)/(n+x)^2\), which attains \(B\) by continuity. Its top multiplicity keeps every later purity at most \(1/2\). Even if a simple top is required, arbitrarily small splittings approach this obstruction at any fixed later time.

The implication runs from short to long. Many small eigenvalues can make the short purity tiny while leaving the long purity near one. The family with \(J\) values \(J^{-1/4}\) next to \(1\) in [the compression test](odd-slab.md) exhibits this with \(A=K^2\). A short purity below the threshold only defeats this sufficient test. In particular the three-state \(K\) with spectrum \(1,1/5,1/5\) has \(B(K^2)<113/128\), while one added trial contrast certifies the desired bound. The optimality here concerns the conclusion using **only** the indicated lower bound.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. On each fixed spatial rectangle take \(A=T^s\) at an integer \(2\le s\le D/3\). Since \(k=D/s\ge3\), the same threshold works without a divisibility hypothesis. Use the [four time directions](../coverage/openai.md) successively. For \(D\ge6\) take \(s=2\lfloor D/6\rfloor\). The [midpoint affinity comparison](replica-loss.md) makes full mutual information at most \(3/50\) nats between opposite slices of the \(s\)-circle sufficient. Indeed \(2(3/50)<30/241\le\log(128/113)\) by \(\log x\ge2(x-1)/(x+1)\) for \(x\ge1\). First test a coarse invariant winding measurement. A measured information above \(3/50\) excludes this information budget by data processing. No smallness of the missing information follows from a small measured value.
- Finite-temperature spin systems (2026-12-22) · ARGUED · A certified second Rényi entropy below \(\log 2\) gives a sharp lower purity bound after increasing inverse temperature on the same finite Hamiltonian. Extensive systems can fail the one-time threshold. Untested.
