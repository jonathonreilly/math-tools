---
name: A finite-time trace test from an open slab
does: Control a periodic doubling error by the operator and Hilbert–Schmidt norms of a connected endpoint kernel.
use_when: A positive slab has easy open boundaries but a poor trial vacuum and many unresolved excited modes.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: Codex derived this conditional application by hand. Lean checked the cleared Schur inequality, residual power sums, a sixteen-block threshold and four-rectangle arithmetic. The spectral and integral steps are hand proofs. No Wilson bound on these norms was established.
source: 237.13 inspiration only, empty cuts and nonempty block https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/physical-amplitude.tex#L155-L204
found: 2026-12-22
---

## Statement

**CHECKED** Conditional application derived here. The manuscript treats a diagram transfer and does not assert this test. Let \(T\ne0\) be positive semidefinite compact self-adjoint, \(K=T^d\) Hilbert–Schmidt, \(d\ge1\) an integer. Take any unit boundary vector \(v\) with \(a=\langle v,Kv\rangle>0\). Put
\[
 u=Kv,\qquad S=K-\frac{uu^*}{a},\qquad
 P=\frac{\langle u,Ku\rangle}{\|u\|^2},\quad q=\|S\|_{\rm op}/P,\quad h=\|S\|_{\rm HS}^2/P^2.
\]
For integer \(D\ge2d,\ n=\lfloor D/d\rfloor\), take \(q^0=1\). With eigenvalues in decreasing order and multiplicities starting at zero,
\[
 \sum_{i\ge1}(\lambda_i(T)/\lambda_0(T))^D\le h q^{n-2},
 \qquad
 0\le \log\frac{(\operatorname{Tr}T^D)^2}{\operatorname{Tr}T^{2D}}
 \le 2\log(1+h q^{n-2})\le2h q^{n-2}.
\]
The threshold \(h q^{n-2}\le1/3000\) for each of the four successive rectangular doublings suffices for the owner's \(1/100\) target. The choice of \(d\) does not require divisibility. At \(D\ge16,\ d=\lfloor D/16\rfloor\), it suffices that \(q\le1/2,\ h\le4\), since \(n\ge16\) and \(4\cdot2^{-14}=1/4096\).

## Why it works

**CHECKED** Cauchy–Schwarz for the form of \(K\) gives \(S\ge0\). The min–max principle gives \(\lambda_{i+1}(K)\le\lambda_i(S)\) by adding \(u\) to the excluded subspace of the first \(i\) residual modes. Also \(\lambda_0(K)\ge P>0\). Discard the remainder \(D-nd\) only on ratios \(\le1\). Each summand is then bounded by \(q^{n-2}(\lambda_{i-1}(S)/P)^2\). Sum and keep the largest squared weight in the denominator. This proof includes every sector. For \(A_j=\langle v,K^jv\rangle\), \(P=A_3/A_2\) and
\[
 P^2 h=\operatorname{Tr}K^2-2A_3/A_1+(A_2/A_1)^2.
\]
The following version avoids estimating these three large quantities separately.

**CHECKED** Suppose \(K\) is a real nonnegative symmetric kernel on a probability space \((X,\mu)\), \(v=1\), \(r(x)=(K1)(x)/a>0\) almost everywhere. The open slab has joint law \(p(dx\,dy)=K(x,y)d\mu(x)d\mu(y)/a\) and marginal \(r\,d\mu\). Define
\[
 b=\int r^2d\mu,\quad d\pi=r^2d\mu/b,\quad
 E(x,y)=\frac{K(x,y)}{a\,r(x)r(y)}-1,\quad
 A=1+\int E\,d\pi\,d\pi .
\]
The unitary \(f\mapsto rf/\sqrt b\) from \(L^2(\pi)\) onto \(L^2(\mu)\) takes \(1\) to \(u/\|u\|\). In these coordinates \(K/(ab)=1\otimes1+E,\ S/(ab)=E\). Thus \(E\) is positive semidefinite, \(A=P/(ab)\ge1\), \(q=\|E\|_{\rm op}/A,\ h=\int E^2\,d\pi\,d\pi/A^2\). For real unit \(f\in L^2(\pi)\) with \(rf\in L^2(r\,d\mu)\),
\[
 0\le t_f:=\frac{\operatorname{Cov}_p(r(X)f(X),r(Y)f(Y))}{b^2 A}
 =\frac{\langle f,Ef\rangle_\pi}{A}\le q .
\]
Consequently \(h q^{n-2}\ge t_f^n\). More generally an orthonormal family gives \(h\ge\sum_f t_f^2\) by Bessel. The **squared** endpoint density matters.

**CHECKED** The local file work/Checks.lean checks schur, residualPower, residualSum, block16 and rectangles with ordered-ring inputs. The Hilbert space, min–max, logarithm and kernel identifications above are outside those checks.

## Limits

For rank-one \(K\), any nonorthogonal \(v\) gives \(S=0\) even when the compression to \(v^\perp\) is almost as large as \(K\). Conversely take uniform measure on \(M+1\) points and \(K=(1-t)1\otimes1+tI\), \(0<t<1\), \(v=1\). Then \(P=1,\ q=t,\ h=Mt^2\). With \(d=1\) the excited sum equals \(Mt^D\). For \(t=1/4,\ D=6\), one excited mode contributes \(1/4096\) and eight give \(1/512\). The operator norm is unchanged. Exact rational checks on these and nonconstant rows are in work/residual_examples.py. No cutoff-independent control follows from finite rank at each cutoff. Failure of the sufficient test alone does not disprove a gap.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open. Compare the open \(d\)-step Wilson endpoint law to the product of its marginals on the same transverse torus. Take \(d\) at a fixed physical fraction of \(D\). Test the covariance first on normalized fundamental loops winding around a transverse cycle, then on local plaquette combinations in the neutral sector. Any \(t_f^n>1/3000\) rules out that slab choice for this sufficient threshold. For the sixteen-block choice, even one Rayleigh quotient above one half rejects its proposed contraction. The estimate still needed is a uniform upper bound for all modes with their multiplicities. Test the same formulas with a charge-one loop for U(1). The operator inequality alone treats both groups alike. At zero coupling parameter \(\beta=0\) the constant transfer kernel has \(h=0\).
