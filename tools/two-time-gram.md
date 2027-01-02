---
name: A two-time Gram test for the full periodic trace
does: Uses two short probe matrices and one total square trace to certify long-time purity with all multiplicities.
use_when: The vacuum is unknown, the probes are not invariant and a scalar gap would lose the number of modes.
kind: decay-and-gaps
field: Transfer operators and spectral theory
status: conditional
checked: CHECKED synthesis by hand, scalar bounds, finite sums and calibration checked in Lean 4.37.1
source: https://arxiv.org/pdf/2612.41445v1 §3.7.3 pp. 87–88 and https://mathpreprints.org/LXLMB.XRCJJ/v1.pdf §3 pp. 15–17 as inspiration only
found: 2026-12-26
---

## Statement

CHECKED conditional synthesis here. Neither paper asserts this estimate. Let \(T\ne0\) be a bounded nonnegative self-adjoint operator with \(A=T^t\) Hilbert–Schmidt for an integer \(t\ge1\). Let \(P\) project onto a nonzero finite orthonormal probe family and \(Q=I-P\). On \(P\mathcal H\) measure the two compressed matrices, and on the full space the trace
\[
 G=PAP,\qquad K=PA^2P,\qquad Z=\mathrm{Tr}\,A^2 .
\]
Write \(J=K-G^2\). Choose \(0<L\le\sqrt{\|K\|}\), \(0<r<1\), \(q=rL\), and \(0\le c<q\). Require
\[
 Z-2\mathrm{tr}\,K+\mathrm{tr}(G^2)\le c^2,\qquad
 (q-c)(q I-G)-J\ \text{is positive semidefinite on some hyperplane of }P\mathcal H .
\]
A hyperplane is a linear subspace of codimension one. For an integer \(D\ge2t\) put \(m=\lfloor D/t\rfloor\), \(S=Z/L^2-1\). Then
\[
 M_D=\frac{\mathrm{Tr}\,T^D}{\|T\|^D}-1\le r^{m-2}S,\qquad
 0\le 2\log\mathrm{Tr}\,T^D-\log\mathrm{Tr}\,T^{2D}\le2M_D .
\]
No ratio at time \(D\) is an input. One may instead supply any independent bound \(\|QAQ\|\le c\) for the first inequality, retaining \(Z\) for the sum.

## Why it works

CHECKED. The coupling into the complement is recorded exactly by \(J=PAQAP\), and expansion into four blocks gives
\(\|QAQ\|_{\rm HS}^2=Z-2\mathrm{tr}\,K+\mathrm{tr}(G^2)\).
For \(x\) in the good hyperplane and \(y\in Q\mathcal H\),
\[
 2\Re\langle QAx,y\rangle\le
 \langle x,Jx\rangle/(q-c)+(q-c)\|y\|^2 .
\]
The matrix inequality makes the full form on \(x+y\) at most \(q\|x+y\|^2\). This subspace misses at most one direction. Min–max gives \(\lambda_2(A)\le q\), whereas \(\|A\|\ge L\). In particular the top is simple. Each remaining normalized eigenvalue \(s_i\) of \(A\) contributes \(s_i^{D/t}\le s_i^2 r^{m-2}\). Sum with multiplicity using \(\sum_{i>1}s_i^2\le S\). Positivity bounds the log ratio above by \(2\log(1+M_D)\) and below by zero.

CHECKED second derivation of the discarded term for a symmetric nonnegative kernel \(a\) on a probability space with \(P\) conditional expectation on finite labels. Draw \(X,X'\) independently conditional on a shared label drawn with its true mass, and an independent such pair \(Y,Y'\). Then
\[
 4\|QAQ\|_{\rm HS}^2=\mathbf E|a(X,Y)-a(X',Y)-a(X,Y')+a(X',Y')|^2 .
\]
Indeed the mixed difference erases each one-variable conditional mean and its four residual terms are pairwise orthogonal by conditional centering. This prices only variation surviving both projections.

## Limits

CHECKED sharp feasibility for arbitrary rank \(N\) in the Hilbert–Schmidt version. Write \(s_1=1\ge s_2\ge\cdots\) as above, padding finite lists by zeros. For fixed \(r\), some rank-\(N\) probes pass the two matrix tests iff \(s_2\le r\) and \(\sum_{j>N}s_j^2<r^2\), assuming the space has dimension at least \(N\). Necessity uses compression interlacing \(\lambda_j(QAQ)\ge\lambda_{j+N}(A)\) on the complement. Sufficiency uses the first \(N\) eigenvectors and \(L=\|A\|\). The separate scalar budget is easiest at that \(L\). This characterizes feasibility, without constructing good physical probes.

CHECKED example. Take \(A\) diagonal with one eigenvalue 1, six copies of \(1/2\) and two zeros. Retain the six middle directions and \(4e_1/5+3e_8/5\). Use \(L=4/5,\ r=2/3,\ c=9/25\). Only the tilted first direction leaks, with amplitude \(12/25\). On the remaining hyperplane \(J=0,\ G=I/2\). The global leakage norm would fail the same scalar comparison. Here \(S=93/32\) and \(m=25\) passes \(3000r^{23}S\le1\). Changing the ninth eigenvalue to 1 preserves both probe matrices and violates the residual test. Thus no inference from those matrices alone works. Lean checks the scalar arithmetic in [TwoTime.lean](../work/2026-12-25/b18/TwoTime.lean), with scope in [coverage.md](../coverage/2026-12-25.md).

## Tried on

- Yang–Mills (2026-12-26) — CHECKED implication, ARGUED application, open. For each of four rectangular Wilson transfers at the same coupling choose \(2t<D\) and require \(3000 r^{m-2} S\le1\). With successive log weights \(8,4,2,1\) this gives the cube target. First test how much of \(Z\) lies in sectors orthogonal to the probes. A missed sector with square trace at least \(q^2\) kills this choice even if the retained data look rank one. The uniform Wilson estimates remain missing.
- Quantum spin systems (2026-12-26) — ARGUED. A finite rank criterion can reject a hidden near-degenerate phase on a torus. A thermodynamic spectral gap needs an additional size comparison.
