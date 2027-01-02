---
name: Growing all rectangular slices from one directional trace
does: Turn one small trace defect and a scalar recurrence into a bound on the entire excited trace for every larger rectangular slice.
use_when: A positive power sum is available along each axis and aspect ratios are unbounded.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex checked the moment ratio, box induction and 4D application by hand, with Lean checks for the arithmetic and finite integer short-trace implication
source: https://github.com/altair-veyr/su2-3d-lattice-gap/blob/5c88519c8559e01e7922325afd29680813f8ca6d/paper-new-2026-v3/paper.pdf §3, pp. 7–11, Lemmas 3.1–3.5 and Theorem 3.7 (three dimensions)
found: 2026-12-26
---

## Statement

PROVED in three dimensions. CHECKED extension with $k$ transverse axes. Let $Z$ be a positive permutation-symmetric array on positive integer sides and, at each fixed section $A$, $Z(t,A)=\sum_i\lambda_i(A)^t$ with summable nonnegative spectrum and simple top $\lambda_0>0$. Write
\[
 D(t;A)=\log[Z(t,A)^2/Z(2t,A)],\quad R_t(A)=\sum_{i>0}(\lambda_i/\lambda_0)^t,\quad
 T_q(r)=2q\log(1+r)-\log(1+r^{2q}),\quad d=T_1 .
\]
Use $U_q=d^{-1}T_q$ on the increasing branch $[0,1/4]$, $q_n=1+1/n$. If $0<r_n\le1/4$, $n\ge s\ge2$, all $k$ iterates stay in that range,
$[U_{q_n}^{\circ k}(r_n)]^{q_n}\le r_{n+1}$ and $D(s;(2s)^k)\le d(r_s)$ (superscript denotes repeated sides), then $D(n;A)\le d(r_n)$ and $R_n(A)\le r_n$ whenever $2s\le A_i\le2n$. In particular $r_n\le e^{-\mu n}$ gives $\log(\lambda_0/\lambda_1)\ge\mu$ for every section with minimum side $\ge2s$.

## Why it works

CHECKED. For normalized excited powers $x_i=(\lambda_i/\lambda_0)^n$, $S_p=\sum_{i>0}x_i^p$, purity $\ge17/25$ forces $R_n<1$ by the maximum probability. Then $D\ge d(R_n)$ since $S_2\le R_n^2$. For $R_n\le r\le1/4$, $q\ge1$, let $C=(1+r^2)/(1+r^{2q})$. The function $x-Cx^{2q-1}$ increases up to $r$ because
$\log((2q-1)Cr^{2q-2})\le 2(q-1)[1-(1-r^2)\log(1/r)]\le0$.
Multiplying by $x_i$ and summing gives $(1+S_2)/(1+S_{2q})\le C$.

Grow one transverse side from $2n$ to $2qn$. Power-norm monotonicity on that axis bounds the first log term by $2q\log Z(n,A)$. The second term uses the old spectrum by symmetry. Insert the moment ratio into $qD+(q-1)\log(1+S_2)+\log((1+S_2)/(1+S_{2q}))$ to obtain $T_q(r)$. At fixed section, advancing time to $qn$ multiplies each cross pair of normalized powers (include $x_0=1$) by at most $r^{q-1}$. Thus $e^{D'}-1\le r^{q-1}C(e^D-1)\le2r^q/(1+r^{2q})$. For the next rectangle clamp every side above $2n$ to $2n$, grow each clamped side with ratio at most $q_n$, then advance time. Both scalar maps increase in their input and $T_q$ increases in $q$.

## Limits

The fixed-time estimate is exact on two levels. The transverse move requires compatible traces. Compare the library's binary-trace-secants for the one-axis comparison. This entry adds simultaneous rectangular control and an explicit schedule. I did not replay the source's numerical initialization or Lean project.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED by hand, conditional on the array hypotheses at a **single coupling**. In four dimensions take $s\ge100$ and assume
\[
 D(s;(2s)^3)\le d(1/64)=\log(4225/4097).
\]
  Then for $N=12s$ one has $16\log Z(N^4)-\log Z((2N)^4)<1/100$. The transfer gap in lattice units on every section of minimum side at least $2s$ is at least $0.36/s$. No proof of the displayed hypothesis on a weak-coupling Wilson sequence is known to me. The quickest adverse test is a nearly isolated top level with a large sum over excited states. A bound just on $\lambda_1/\lambda_0$ misses that sum.

  **CHECKED · Schedule.** Start at $r_s=1/64$ and iterate the recurrence at equality with $k=3$. For $0<u,r\le1/32$, $q\ge1$,
\[
 d'(u)=\frac{2(1-u)}{(1+u)(1+u^2)}>1.87,\qquad
 \partial_q T_q(r)\le 2r(1+r\log(1/r))<2.22r .
\]
  Here $r\log(1/r)$ increases up to $1/32$ on this interval and $\log32<3.5$. Integrate the implicit derivative starting at $U_1(r)=r$ to get $U_q(r)\le r\exp(5(q-1)/4)$ up to a first exit. Three moves cost at most $e^{3.75/n}<2$, so starting at most at $1/64$ prevents exit. With $L_n=-\log r_n$,
\[
 L_{n+1}\ge(1+1/n)(L_n-3.75/n), \qquad L_n\ge 3.79+0.36n/s .
\]
  Indeed $L_s=\log64>4.15$. When $L_n\ge\log64$ the first inequality strictly increases $L_n$, preserving the starting condition for the next three moves. For the linear lower bound the induction reduces to $379n\ge375(n+1)$. The log bounds follow from $\log 2=2\sum_{j\ge0}3^{-2j-1}/(2j+1)$ by keeping three terms below and bounding $1/(2j+1)$ by $1/3$ for $j\ge1$ above.

  **CHECKED · Return to the full box.** $L_N\ge8.11$ gives $r_N<1/3000$ by $e^{8.11}>(2.718)^8(1+0.11)>3000$. Double one side at a time, writing $F_i$ for the log partition function with $i$ sides already doubled. Each $2F_i-F_{i+1}$ is a directional defect at time $N$, with transverse sides in $[2s,2N]$. Thus
\[
 16F_0-F_4=\sum_{i=0}^3 2^{3-i}(2F_i-F_{i+1})\le15d(r_N)\le30r_N<1/100 .
\]
  Multiplying the physical size by 12 is harmless only when that size is admissible. No change of coupling has been justified. [Envelope.lean](../work/2026-12-23/b03/Envelope.lean) and its kernel log cover the cleared arithmetic, common-scale integer induction and telescoping identity. The real inequalities, transfer argument and continuum implications are outside that file.

  **CHECKED · Optional shorter trace.** For even $s$, on the same section, it suffices that $K=Z(s/2)^4/Z(2s)\le6561/4097$. This sharp two-level threshold adapts [paper 07, §4.1, pp. 7–8](https://github.com/altair-veyr/su2-3d-lattice-gap/blob/5c88519c8559e01e7922325afd29680813f8ca6d/note-continuum-2026-v3/note.pdf). Normalize by the leading half-time power. Put $x_i=(\lambda_i/\lambda_0)^{s/2}$ for $i>0$, $R=\sum x_i$, $A=\sum x_i^2$, $B=\sum x_i^4$. Then $K=(1+R)^4/(1+B)\ge(1+R)^3$ forces $R<1$.

  If $1/8\le R\le1$, then $65(1+R)^2-81(1+R^2)=2(8R-1)(8-R)\ge0$. Since $A\le R^2$, square and use the bound on $K$ to obtain $4097(1+A)^2\le4225(1+B)$.

  If $R\le1/8$, expand the fourth power to get $3A^2\le2B+R^4$ by keeping only pure powers and pairs of squares. Since $64A\le1$,
\[
 8192[4225(1+B)-4097(1+A)^2]\ \ge\
 (1-64A)(1044351-286784A)\ge0.
\]
  For the first inequality substitute $2B\ge3A^2-R^4$ and $4096R^4\le1$. Both cases give $D(s)\le\log(4225/4097)$. The half-time weights $(8,1)$ attain both thresholds. Increasing the smaller weight a little increases both ratios, so a larger $K$ threshold would fail for general spectra.

  [ShortTrace.lean](../work/2026-12-23/b03/ShortTrace.lean) and its kernel log check the implication for an arbitrary finite list of nonnegative integer half-time weights with positive largest weight. CHECKED by hand for reals. The same algebra applies to real powers, with the moment inequalities passing by monotone limits when the first sum is finite. Measuring $K$ at a few cutoffs would leave uniformity open.
