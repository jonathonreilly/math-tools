---
name: Trace bound by compressing the exterior square
does: Bound the full doubling defect from two compressed slab operators and two shorter periodic traces, including every discarded mode.
use_when: One has trial functions for low modes but no invariant trial space, vacuum vector or uniform pointwise mixing bound.
kind: decay-and-gaps
field: Operator theory and statistical mechanics
status: conditional
checked: CHECKED here by hand for Hilbert–Schmidt operators. Lean 4.37.1 checked the rational six-step polynomial and scalar tests in work/Slab.lean. Wilson estimates open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quantitative-lower-bounds-for-trace-reconstruction-September-24-2026/paper.pdf §7 isolate the odd contribution, inspiration only. The operator estimate is derived here, independently of the paper's channel hypotheses.
found: 2026-12-22
---

## Statement

CHECKED · Let \(K\ne0\) be a positive semidefinite Hilbert–Schmidt operator on a separable Hilbert space. For an integer \(m\ge3\), put \(p_j=\operatorname{Tr}K^j\) for \(j\ge2\) and
\[
 R=\frac{p_m^2-p_{2m}}{p_m^2+p_{2m}},\qquad
 h=2\log p_m-\log p_{2m}=\log\frac{1+R}{1-R}.
\]
For a positive trace-class \(X\) write \(e_2(X)=((\operatorname{Tr}X)^2-\operatorname{Tr}X^2)/2\) and \(s_2(X)=((\operatorname{Tr}X)^2+\operatorname{Tr}X^2)/2\). Count multiplicities.

Take any finite-rank orthogonal projection \(P\) with \(C=PKP|_{PH}\ne0\). Set \(L=PK^2P|_{PH}\). The eigenvalues of \(C\) are in decreasing order, padded by zeros. Define nonnegative \(a,b,d\) by
\[
 a=\lambda_1(C)\lambda_2(C),\qquad
 b^2=e_2(L)-e_2(C^2),\qquad
 d^2=\tfrac12(p_2^2-p_4)-2e_2(L)+e_2(C^2).
\]
Then, for \(B=\left(\begin{smallmatrix}a&b\\ b&d\end{smallmatrix}\right)\),
\[
 \boxed{\quad 0\le R\le N/H_m,\quad
 N=e_2(C^m)+\operatorname{tr}(B^m)-a^m,\quad H_m=s_2(C^m)>0.\quad}
\]
Everything is invariant under a common rescaling \(K\mapsto cK\), \(c>0\), after forming the ratios. The only uncompressed inputs are \(p_2,p_4\), both shorter than \(m\) for \(m>4\).

CHECKED · For six steps the remainder is
\[
 d^6+6b^2(a^4+a^3d+a^2d^2+ad^3+d^4)
 +b^4(9a^2+12ad+9d^2)+2b^6 .
\]
If \(3001N\le H_6\), then \(R\le1/3001\) and \(h\le 2R/(1-R)\le1/1500\). Conversely \(R>1/2999\) forces \(h>1/1500\) since \(h\ge2R/(1+R)\). The sufficient and rejection tests deliberately leave a small interval.

## Why it works

CHECKED · Take the antisymmetric and symmetric restrictions \(A=\bigwedge^2 K,\ S=\operatorname{Sym}^2 K\) of \(K\otimes K\). Diagonalizing gives \(R=\operatorname{Tr}A^m/\operatorname{Tr}S^m\). The vacuum paired with itself has vanished from the numerator. On the antisymmetric space put \(F=\bigwedge^2 P,\ Q=I-F\). Multiplicativity gives
\[
 FAF|_{F}=\bigwedge^2 C,\qquad FA^2F|_{F}=\bigwedge^2 L .
\]
In particular \(\|FAF\|_{\rm op}=a\), \(\|QAF\|_{\rm HS}^2=b^2\), and \(\|QAQ\|_{\rm HS}^2=d^2\) by splitting the total squared Hilbert–Schmidt norm into its four blocks. This proves nonnegativity even for a noncommuting \(P\).

Expand the trace of \(A^m\) by inserting \(F+Q\) at each of the \(m\) places on the cycle. Retain the all-\(F\) trace \(e_2(C^m)\) exactly. Every mixed word crosses at least twice. Apply Schatten Hölder with two crossing factors in Hilbert–Schmidt norm and all other factors in operator norm, using \(a,b,d\) as majorants for the corresponding blocks. In the all-\(Q\) word take any two factors in Hilbert–Schmidt norm. Summing these products gives \(\operatorname{tr}(B^m)-a^m\). No positivity of individual word traces is needed. In the denominator min–max gives \(\lambda_i(C)\le\lambda_i(K)\), hence \(\operatorname{Tr}S^m\ge H_m\).

For fixed \(K\), if finite-rank \(P_n\uparrow I\) strongly, both \(P_n K P_n\to K\) and \(F_n A F_n\to A\) in Hilbert–Schmidt norm by finite-rank approximation. Thus \(b,d\to0\), and the traces of powers of degree at least two converge by Hölder. The certificate tends to the exact ratio. Uniform rank in a cutoff limit is a separate question.

## Limits

CHECKED · A cheap obstruction comes before any choice of trial functions. Normalize \(\|K\|_{\rm op}=1\), put \(X=p_2\) and let \(n=\operatorname{rank}P\). Since \(p_4\le X,\ L\le I\),
\[
 d^2\ge (X^2-X)/2-n(n-1),\qquad H_6\le n(n+1)/2 .
\]
If \(3001[(X^2-X)/2-n(n-1)]_+^3>n(n+1)/2\), **no** rank-\(n\) choice can pass. One may replace \(X\) here by the observable lower bound \(p_2/\sqrt{p_4}\) in the original units. For a diagonal spectrum \(1\) and \(J\) copies of \(J^{-1/4}\), \(p_2=1+\sqrt J\) but \(p_6=1+J^{-1/2},\ p_{12}=1+J^{-2}\). The true \(h\) tends to zero while all fixed ranks eventually fail. A large upper bound alone never rejects a box.

CITED · The library's `pairing-projection` measures the swap bit. Its `compressed-trace` uses a compressed relative gap and a discarded probability on the long circle. Here two crossings are charged by short-slab second moments after antisymmetrizing. No priority claim. The manuscript in the source field supplies the [parity idea](odd-subtree.md) only.

CHECKED · [Lean source](../work/openai/b15/Slab.lean) and kernel log cover rational polynomial identities, linear comparisons and the toy spectra's arithmetic. The Hilbert space argument, spectral identifications, real logarithms and continuum application are outside those checks.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Write \(K=T^u,\ u=\lfloor D/6\rfloor\ge1\) for one direction at a time at fixed coupling. A pass at \(6u\) transfers to \(D\) by the [purity comparison](purity-powers.md) at exponent \(D/(6u)\), keeping the spatial shape unchanged. Form \(C_{ij}=\langle f_i,Kf_j\rangle,\ L_{ij}=\langle Kf_i,Kf_j\rangle\) from orthonormal gauge-invariant trial functions on a spatial slice. Start with the short-circle marginal's square root and its products with a few centered smeared loop traces, removing dependencies before orthonormalization. The full \(p_2,p_4\) use the same spatial rectangle at times \(2u,4u\). First use the rank obstruction. Then a large \(b\) tests whether evolution immediately leaves the proposed space. A constructive proof needs certified inputs, including upper bounds on the residual differences, on all [four shapes](../coverage/openai.md).
- Three-state test (2026-12-22) · CHECKED · On the uniform space let \(K=I/5+4P_{\rm const}/5\). Its eigenvalues are \(1,1/5,1/5\). With the constant alone, \(3001N=3001(2/25+1/625)^3>1=H_6\). Add any one unit contrast. Now \(b=0,\ N=5^{-6}+(1/25+1/625)^3\), and \(3001N\le1\le H_6\). The refined test works on the very same kernel.
- Gauge and multiplicity controls (2026-12-22) · CHECKED · On Haar SU(2) viewed as the unit quaternions use the nonnegative kernel \(1+\operatorname{Re}(xy^{-1})=1+x\cdot y\). Its nonzero spectrum is \(1,1/4,1/4,1/4,1/4\) by the spherical second moments. Average conjugacy **independently at both ends**. Only \(1+\operatorname{Re}x\operatorname{Re}y\) remains, with eigenvalues \(1,1/4\). Taking \(P=P_{\rm const}\) gives \(N=4^{-6}, H_6=1\), a pass. Before averaging the actual \(R>1/2999\). On U(1) conjugation is trivial, the same kernel has spectrum \(1,1/2,1/2\), and again \(R>1/2999\). Even two independent projected SU(2) copies fail the equal budget since each \(p_j=(1+4^{-j})^2\) for their tensor product gives \(R>1/2999\) at \(m=6\). These are toy kernels. The tests exclude a proof based solely on local conjugation and replication, and do not supply Wilson dynamics.
