---
name: Sharp uniform threshold for a dyadic three-trace test
does: Bounds the whole excited trace by relative variances at dyadic times with the optimal uniform threshold and no ground normalization in the test.
use_when: The same transfer is available at several periods and a change in its cut law is easier to control than a full trace.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: CHECKED here by hand for the sharp threshold. Lean 4.37.1 checks a rational descent with moment hypotheses, the improved threshold comparison and the fivefold budget. Application open.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L14594-L14644 (§23, unweighted positive moments, inspiration only. This strengthens LIBRARY tools/dyadic-trace-ratio.md, whose original motivation is https://arxiv.org/abs/2612.41275 §3)
found: 2026-12-27
---

## Statement

**CHECKED, independent refinement.** Let \(T\) be bounded positive semidefinite and self-adjoint with a simple largest eigenvalue \(\lambda_0>0\) and \(T^u\) trace class for some \(u>0\). Use
\[
 Z_t=\operatorname{Tr}T^t,\quad A(t)=Z_t/\lambda_0^t-1,\quad
 R(t)=\frac{Z_t Z_{3t}}{Z_{2t}^2}-1,\qquad t=2^j u,\ j\ge0.
\]
A convenient rational test is
\[
 \boxed{\quad R(t)\le90/841\text{ at every such }t
       \quad\Longrightarrow\quad A(u)<4/25.\quad}
\]
The earlier \(k=2\) test needed \(R\le1/25\) to give \(A\le1/4\). The new test more than doubles the allowance and reduces the tail. A terminal bound \(A(2^J u)<4/25\) suffices with just the \(J\) preceding tests.

**CHECKED, sharp version.** Let \(f(x)=x(1-x)^2/(1+x^2)^2\), \(m=2-\sqrt3\). Let \(x_*\) be the unique solution of \(f(x)=f(x^2)\) in \(m<x<\sqrt m\). For a desired \(0<r<1\) put \(b=\min(r,x_*^2)\). The condition \(R(t)< f(b)\) at every dyadic time implies \(A(u)<r\). This is the largest threshold for the strict test with only these assumptions. The numerical cap above avoids finding the root.

## Why it works

**CHECKED.** At time \(t\) list the excited ratios \(x_i=(\lambda_i/\lambda_0)^t\), including multiplicities. Write \(A,B,C\) for the sums of their first, second and third powers. Then \(B=A(2t)\), \(B\le A^2\), \(B^2\le AC\) by Cauchy–Schwarz. For \(A>0\),
\[
 R=\frac{A-2B+C+AC-B^2}{(1+B)^2}
 \ \ge\ \frac{(A-B)^2}{A(1+B)^2}.
\]
In fact multiplying the numerator by \(A\) and subtracting \((A-B)^2\) leaves \((1+A)(AC-B^2)\). Retain this comparison before replacing any individual \(x_i\) by an upper bound.

Suppose \(B<b\) and \(A\ge b\). The lower bound decreases in \(B\) up to \(A\). On \(b\le A\le\sqrt b\) use \(B\le A^2\) to get \(R\ge f(A)\). For \(A\ge\sqrt b\) use \(B<b\) to get \(R>(A-b)^2/[A(1+b)^2]\ge f(\sqrt b)\). On \((0,1)\) the derivative of \(f\) has sign \(1-4x+x^2\), so the minimum on the first interval is at an endpoint. Taking \(b=4/25\) gives
\[
 f(4/25)>f(2/5)=90/841 .
\]
Equality at the upper endpoint is ruled out by \(B<b\). Thus \(A<b\). Descend from a finite late scale at which \(A<b\), available by dominated convergence at each fixed operator. No uniform terminal time is required if all scales are tested.

For the sharp version, \(f(x)\) decreases and \(f(x^2)\) increases between \(m\) and \(\sqrt m\), with opposite order at the two endpoints. Thus \(f(b)\le f(\sqrt b)\). The same descent works. To see optimality take a spectrum with just one excited ratio at time \(u\). For \(r\le x_*^2\) take that ratio equal to \(r\). For \(r>x_*^2\) take \(x_*^{1/2^k}\ge r\) for some \(k\). Then \(R(t)\) is exactly \(f\) of the current ratio. Its dyadic maximum is \(f(b)\), and the initial tail fails the strict conclusion.

**CHECKED, cut interpretation.** If the kernels \(F=K_{t/2}\), \(G=K_{3t/2}\) are strictly positive and symmetric, \(p=F^2/Z_t,\ q=FG/Z_{2t}\) are two endpoint densities on the same product space, using pointwise multiplication. Then \(R=\chi^2(q\Vert p)\), by integrating \(q^2/p\). The square-root affinity of \(F^2/Z_t\) and \(G^2/Z_{3t}\) is \((1+R)^{-1/2}\). For a finite sequential reveal of all coordinates, the likelihood martingale \(L_i\) for \(q/p\) gives \(R=\sum_i\mathbb E_p[L_{i-1}^2\chi^2(q_i\Vert p_i)]\) with conditional laws given the previous coordinates. This follows by orthogonality of the successive increments.

**CITED / CHECKED.** The earlier library entry supplied the three traces, cut laws and descent. The starting point here was §23's [positive moment argument](squared-moments.md). The sharp optimization and spectral application are my derivation, absent from the manuscript. Lean (work file, not in this library) proves the rational step for \(x=25A,y=25B,z=25C\) under the two moment inequalities and iterates it. Kernel log (work file, not in this library). The trace interpretation, limits and optimal real threshold are hand arguments.

**CHECKED, denser times.** If every real time \(t\ge u\) is available, \(R(t)<1/8\) implies \(A(u)<m\). Otherwise continuity and eventual decay give \(A(t)=m\) somewhere, where \(R\ge f(m)=1/8\). A two-level spectrum with ratio \(m\) attains equality. A lattice version uses all even \(t\ge u\), for even \(u>2\). Set \(b_u=m^{2u/(u+2)}\). It suffices that
\[
 R(t)<\frac{(m-b_u)^2}{m(1+b_u)^2}.
\]
Indeed if the conclusion fails there is a last such even time with \(A(t)\ge m\). Then \(B=A(2t)\le A(t+2)^{2t/(t+2)}<b_u<m\), by the power inequality for a sum of nonnegative terms. Insert this into the lower bound above. This cap tends to \(1/8\) as the mesh time \(u\) increases. The price is more tests and a larger tail. Sevenfold time suffices since \(m<27/100\) and \(30(27/100)^7<1/100\).

## Limits

**CHECKED.** Two equal top levels alone give zero variance forever. A fixed finite time list without a terminal anchor misses a nearly repeated top. If a symmetric kernel on a probability space has \(\ell\le K\le1\), \(\ell>0\), one possible terminal estimate is \(A(s)\le\ell^{-2}(1-\ell)^{s-2}\) for \(s>2\). The ground-state Markov transform has a common component of mass at least \(\ell\) from the density proportional to the top eigenfunction, so contracts oscillations. Also \(\lambda_0\ge\ell\) and \(\operatorname{Tr}T^2\le1\). This terminal estimate can deteriorate with cutoff. The hypothesis on **all earlier tests** still has to be met.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), worth trying, open.** On each of the four successive doubling rectangles at the same coupling take even \(u=2\lfloor D/10\rfloor>0\). A rational pass gives \(A(D)\le A(u)^5\) since \(D\ge5u\). The corresponding cost \(2\log Z_D-\log Z_{2D}\) on a fixed spatial triple is at most \(2A(D)\). Weights \(8,4,2,1\) give \(30(4/25)^5<1/100\). At \(u=D\) the earlier \(k=55\) option remains valid by the sharp test with \(r=1/3025\), or by its original weaker threshold. For a neutral-sector test the top must be the physical top. First try one bounded gauge-invariant endpoint observable. If its squared mean change divided by its positive variance under \(p\) exceeds \(90/841\), the rational test fails at that time. A small value gives no upper bound. Check area growth and weak four-dimensional U(1) before using a proposed uniform estimate.
