---
name: Charging positive drift to small-distance rows
does: Bound a directed comparison average by a quadratic mismatch cost even when saturated columns have no radius constraint.
use_when: Geometric comparisons fail at probability one and direct rowwise estimates lose the drift sign.
kind: bound
field: Metric approximation algorithms
status: proved
checked: CHECKED by Codex — verified the positive-row implication, saturation exception, receiver interpolation and cancellation. The scalar tables in Appendix A were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Approximation-Threshold-for-Metric-k-Median-September-24-2026/main.pdf §4, finite comparison theorem, Appendix A for scalar estimates and §5 for the potential
found: 2026-12-26
---

## Statement

**PROVED.** On a finite probability space sample \(i,t\) independently with the same law. Let \(D_i,R_i\ge0,\ \mathbb E D=1,\ s_i,q_{ti}\in[0,1],\ 0\le x\le1,\ 0<y\le1\). Put
\[
 P=\int_0^1 u e^{-ux}du,\quad A=1+2\int_0^1(1-e^{-ux})du,\quad
 m=A-1-2xP,\quad C_i=1-Ps_i,\quad r_i=\mathbb E_t q_{ti}.
\]
Require \(R_i(1-Pq_{ti})\le D_i+D_t\) whenever \(q_{ti}<1\). Then
\[
 \mathbb E_i\left[
 C_i(1-r_i)R_i+r_i\{mD_i+(2-s_i)Py(D_i+1)\}
 -C_i(D_i+1)-\mathbb E_t(1-q_{ti})(D_t-(1+m+2Py)D_i)_+
 \right]\le 2P(y-x)^2/y .
\]
The proof gives the stronger \(2P(y-x)_+^2\). No symmetry of \(q\) is required.

## Why it works

**PROVED.** Raise \(y\) to \(\max(y,x)\) on the left by monotonicity, call this value \(Y\), put \(z=P(Y-x)^2\), and use affinity to take \(s_i=0,1\). Subtract \((0.4D_i+1.6)z\) from each modified row to form \(F_i\). The total subtraction is \(2z\). For \(r_i>0\) put
\[
 U_i'=\frac{r_i\{mD_i+(2-s_i)PY(D_i+1)\}-(0.4D_i+1.6)z}{C_i r_i}.
\]
The source's scalar certificates and row estimates imply that a positive row has \(0<r_i<1,\ D_i>d_{s_i}\) with \(d_0=.52,d_1=.4\), and
\[
 U_i'\le(D_i+1)(1-P)/(1-Pr_i),\quad U_i'-D_i\le H_{s_i},
\quad H_0=.394-.42(1-x)^2+.04(1-x)^3,\quad H_1=.25.
\]

**CHECKED.** Dropping the negative hinge forces \(R_i>(D_i+1)/(1-Pr_i)\) for a positive row. Hence \(U_i'\le(1-P)R_i\). Whenever \(q=q_{ti}<1\), \((1-q)R_i+qU_i'\le D_i+D_t\). Only saturated columns can supply excess. The row is thus bounded by \(\mathbb E_t\Gamma_{it}\), where \(\Gamma_{it}=1_{F_i>0}(H_{s_i}-D_t)_+\). All receivers have \(D_t<.394\), disjoint from donors.

**PROVED receiver step.** Put \(\psi=(1-q)/(1-Pq)\), \(\kappa=C_i\psi-(1-q)\), \(k=\max_{q\in[0,1]}\kappa\), \(b=(2-s_i)PY,\ a=1+m+2PY\). A majorant for \(F_i\) after averaging over \(t\) is the average of
\[
 I(D)=[mD+b(D+1)]q+D(C_i\psi+a(1-q)-C_i)
 -(.4D+1.6)z-C_i+k-(k-\kappa)D_t
\]
at \(D=D_i\). It uses \(\mathbb E D_t=1\) before centering. The scalar estimates give \(I(.394)\le0\) and \(I(0)\le- H_{s_t}\) for a donor \(t\), otherwise \(I(0)\le0\). By convexity of \(I(D)+1_{F_t>0}(H_{s_t}-D)_+\), the whole interval is covered. Thus \(F_i+\mathbb E_t\Gamma_{ti}\le0\) for receivers. Exchanging the two finite sums cancels all charges.

## Limits

Testing endpoints on the original constrained expression would change admissibility. Interpolate only the majorant. The numeric cutoffs depend on the paper's rational minorants and Bernstein coefficients. This is a bound for an average, even when individual rows are positive.

## Tried on

- **ARGUED — SU(2) transfer estimate (2026-12-26), untested.** For a deficit on two independent boundary samples, look for a directed charge supported only where comparison saturates. Test the low-cost receiver inequality first on the diagonal and the smallest nonzero channel. A common product law and a Wilson-specific gain are missing. The scalar constants alone are group blind.
- **ARGUED — Metric facility location rounding (2026-12-26), untested.** For an analogous tapered rule check the normalized inequality on a two-distance distribution with one saturated column before searching for new scalar certificates.
