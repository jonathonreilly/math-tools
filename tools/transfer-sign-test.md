---
name: A sign test for local determinant representations
does: Lower-bound the number of determinant factors needed to represent independent time-slice sources by disjoint monotone column weights.
use_when: A positive transfer trace is to be compared to a sum of logarithms of Gram determinants by matching local field derivatives.
kind: counterexample
field: Operator theory and lattice statistical mechanics
status: proved
checked: Codex proved the transfer and determinant signs by hand and checked strictness for SU(2) by polynomial density
source: https://hexagonmath.org/pdf/2612.07262v1 Theorem 3.2, pp. 5–6, source of the determinant sign. Transfer obstruction derived here
found: 2026-12-26
---

## Statement

**CHECKED by hand here.** Let \(T\) be positive, self-adjoint, injective and Hilbert–Schmidt on a nonzero Hilbert space. Let \(F\) be bounded self-adjoint and nonscalar. Give each of \(L\ge3\) periodic slices its own real field and set
\[
 G(t)=\log\operatorname{Tr}\prod_{i=1}^L (e^{t_i F}T).
\]
Use the real setting or assume the trace is real near zero, as for a positive scalar kernel and real multiplication fields. At zero all distinct mixed derivatives \(G_{ij}\) are strictly positive.

Suppose near zero \(G\) equals a sum of single-variable terms and \(k\) positive multiples of log determinants of this form, with \(C^2\) fields and finitely many fixed complex column vectors.
\[
 \log\det H(t),\qquad H(t)=\sum_a e^{h_a(t)} v_a v_a^*>0 .
\]
Each column weight in each factor depends on at most one of the fields. Within each factor, all columns responding to a given field have the same weak derivative sign at zero. These signs may vary between factors and fields. Then **\(2^k\ge L\)**. Even matching just the off-diagonal Hessian requires this bound. More precisely, all \(L\) sign vectors must differ, with any consistent choice for zero derivatives. Reversing every sign together in a second factor gives no extra separation.

## Why it works

CHECKED. In an eigenbasis with \(T e_a=\lambda_a e_a\), center \(M=F-\operatorname{Tr}(FT^L)I/\operatorname{Tr}(T^L)\). At separation \(d\) between 1 and \(L-1\),
\[
 G_{ij}(0)=\frac{\operatorname{Tr}(M T^d M T^{L-d})}{\operatorname{Tr} T^L}
 =\frac{\sum_{a,b}\lambda_b^d\lambda_a^{L-d}|M_{ab}|^2}{\sum_a\lambda_a^L}>0 .
\]
Two Hilbert–Schmidt factors justify differentiation and the trace, and all eigenvalues are positive. Some entry of \(M\) is nonzero.

PROVED in the source via squared minors for the underlying determinant sign. CHECKED directly here. For distinct fields, \(H_{ij}=0\) and the mixed derivative is
\[
 -\operatorname{Tr}(H^{-1}H_i H^{-1}H_j).
\]
If the two signs agree, the two conjugates by \(H^{-1/2}\) are both positive semidefinite or both negative semidefinite. Their product has nonnegative trace. A repeated sign vector therefore makes the sum nonpositive at one strictly positive entry. For example three independent fields defeat a single factor, even with a second copy carrying exactly reversed signs.

## Limits

Any factor mixing several fields on one column, opposite signs on different columns for the same field, a negative multiple, or a nondiagonal interaction left outside the determinants can evade the proof. In particular the source's doubled construction has paired opposite fields, so this is **not** an obstruction to every use of its theorem. For \(2^k<L\) the maximum error in the mixed entries is at least the least positive covariance. This minimum can tend to zero with size or cutoff.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Failed for a direct local representation with fixed \(k\). CHECKED for periodic SU(2) at every \(\beta>0\), spatial side at least three. Insert the real half trace of the same spatial plaquette at each time, a nonscalar gauge-invariant multiplication \(F\). Here is why injectivity holds on the physical space. Split the spatial weight into two strictly positive bounded halves \(W\). For time links equal to identity the cross-slice kernel is, up to constants, \(K(x,y)=\exp(\beta\sum_e x_e\cdot y_e)\), with spatial links unit quaternions and product Haar. Integrating time links averages the next slice over vertex gauge transformations, since each time link acts at the corresponding vertex. The kernel is invariant under simultaneous such transformations. On invariant functions this gives \(T=WKW\), with trace powers equal to the periodic integral by composition. The continuous kernel is Hilbert–Schmidt. Expanding the exponential gives a positive sum of squared integrals against every coordinate monomial in its quadratic form, with strictly positive coefficients. Vanishing forces orthogonality to all polynomials, dense by Stone–Weierstrass, and hence a zero function. Multiplication by \(W\) preserves injectivity. Compact U(1) has the same obstruction. This calculation supplies no gap estimate.
