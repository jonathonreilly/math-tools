---
name: Testing trace purity by repeated disjoint observations
does: Bound how often each of several disjoint events can persist around a period if its doubled trace ratio is near one.
use_when: One can observe a short periodic box at three or more times but cannot identify a vacuum vector.
kind: decay-and-gaps
field: Statistical mechanics and spectral theory
status: conditional
checked: CHECKED by Codex by hand for the compression and trace inequalities. Rational implications and examples kernel-checked in work/Persistence.lean.
source: https://doi.org/10.5281/zenodo.25645084 §3.3, p. 5, for the event compression. The periodic criterion is derived here.
found: 2026-12-28
---

## Statement

**PROVED in the paper, here in abstract form.** For a nonnegative self-adjoint \(H\), let \(P_t=e^{-tH}\), let \(M\) be an orthogonal projection and \(\Omega\) a unit vector. Suppose
\(\langle M\Omega,(M P_\delta M)^N M\Omega\rangle\ge e^{-A}\)
with \(N\ge1,\ \delta>0,\ A\ge0\). For any \(\nu>0\) put \(b=e^{-(A+\nu)/N}\). There is a unit \(w=Mw\) with \(\langle w,P_\delta w\rangle\ge b\). For \(v=P_\delta w/\|P_\delta w\|\),
\[
 \|H^{1/2}v\|^2\le(1-b)/(\delta b^2),\qquad
 \|(I-M)v\|^2\le(1-b)/b^2,\qquad
 \|M P_t\|\ge b^{t/\delta}\quad(t\ge\delta).
\]

**CHECKED extension to a periodic trace.** Let \(S\ge0\) be a compact self-adjoint operator with \(\operatorname{Tr} S^N=1\) for an integer \(N\ge2\). For finitely many pairwise orthogonal projections \(M_i\), set
\[
 R=\operatorname{Tr}S^{2N},\qquad p_i=\operatorname{Tr}(M_i S^N),\qquad
 y_i=\operatorname{Tr}[(M_i S M_i)^N].
\]
For \(0<\epsilon<1\), a **necessary** condition for \(R\ge1-\epsilon\) is
\[
 \boxed{\quad
 \sum_i\left(y_i^{1/N}-\frac{p_i}{(1-\epsilon)^{1-1/N}}\right)_+^N
 \ \le\ \frac{\epsilon}{2(1-\epsilon)} .\quad}
\]
The weaker test replacing the denominator inside the sum by \(1-\epsilon\) works too. With multiplication by disjoint event indicators in a positive path representation, \(p_i\) is the single-time probability, \(y_i\) the probability that all \(N\) equally spaced readings belong to that same event. No independence assumption on the readings.

## Why it works

**CHECKED.** For the open chain take an \(N\)th root of the positive compression norm bound and use the variational principle. Spectral Jensen yields the long-time statement. For \(x\ge0\), both \(xe^{-2x}\) and \((1-e^{-x})^2\) are bounded by \(1-e^{-x}\). Use \(\|P_\delta w\|\ge b\) and \((I-M)w=0\). This turns an area cost \(A=O(L^2)\) over \(N\delta=L\) into \(O(L)\) energy when \(L\delta\) stays small.

For the trace write \(S=\lambda |v_0\rangle\langle v_0|+B\), removing one top unit eigenvector. Put \(q=\lambda^N,\ e=1-q,\ r_i=\operatorname{Tr}(M_i B^N)\). The normalized spectral weights sum to one, with largest \(q\). Hence \(R\le q\), \(R\le q^2+e^2\), so \(2(1-\epsilon)e\le 2qe\le1-R\le\epsilon\). Also \(\sum_i r_i\le e\).

Diagonalize the compression of \(B\) on the range of \(M_i\). Jensen on each unit eigenvector, summed, gives \(\operatorname{Tr}[(M_i B M_i)^N]\le r_i\). The Schatten \(N\)-norm triangle inequality then gives
\[
 y_i^{1/N}\le \lambda\|M_i v_0\|^2+r_i^{1/N}
 =\frac{p_i-r_i}{q^{1-1/N}}+r_i^{1/N}.
\]
Subtract, take positive parts, raise to \(N\) and sum. This spends the total excited weight only once.

## Limits

Small values do not certify purity. A single trivial label always passes. Disjointness pays for the sum. Overlapping tests need a multiplicity bound. The library's label-minors test uses an entire two-time table. This criterion uses only diagonal repeated events, works at odd \(N\), and does not require a positive kernel for the operator inequality. Neither the spectral proof nor any Wilson input has been formalized. The Lean check covers rational scalar implications and the arithmetic below.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, open. At a single rectangular doubling of length \(D=Nu\) set \(S=T^u/(\operatorname{Tr} T^D)^{1/N}\) for the positive transfer. With the same per-step normalization, \(R=Z(2D)/Z(D)^2\) along that axis with other lengths fixed. For weight \(w\in\{8,4,2,1\}\) in the four-axis telescope, all costs are nonnegative. The proposed box bound forces \(R\ge e^{-0.01/w}\ge1-0.01/w\). Bin the three spatial winding-loop signs on a slice, with any zeros assigned deterministically. Start with three readings if \(3\mid D\), or four if \(4\mid D\). Even the loose choice \(\epsilon=0.01\) gives a veto above \(1/198\). Use certified lower bounds for \(y_i\) and upper bounds for \(p_i\). A violation rules out that box only. The implication also holds for U(1).
- **CHECKED controls.** Rank one gives \(y_i=p_i^N\), hence zero. For \(S=I_{2^N}/2\) and coordinate labels, \(y_i=p_i=2^{-N}\). The weaker statistic at \(N=3\) exceeds \(8(1/3)^3\), at \(N=4\) exceeds \(16(2/5)^4\). Both fail the necessary condition, as expected for a perfectly retained label.
