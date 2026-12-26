---
name: Distance to the commutant from sparse edge assignments
does: Build operators with uniformly bounded translation differences but unbounded distance to invariant operators.
use_when: An edge can be assigned to one of its endpoints with small load there, while the total number of labels is large.
kind: counterexample
field: Operator algebras
status: proved
checked: Codex checked the edge factorization, collision energy and distance inequality. The probabilistic frame constants were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Unitarizability-Implies-Amenability-for-Countable-Groups-September-23-2026/paper.pdf §§2–5, Distance from the translation commutant and The masked operator estimate
found: 2026-12-22
---

## Statement

**PROVED.** Take a countable group \(G\), labels \(s_1,\ldots,s_n\in G\) with repetition, and \(a(x,i)\in\{0,1\}\) with at most \(r\) ones at each departure \(x\) and at most \(r\) zeros at each arrival \(y=xs_i\). Let \(v_i\) be unit vectors in \(\mathbb C^k\) such that every matrix of at most \(2r\) of these columns has norm at most \(b\). On \(\ell^2(G;\mathbb C^k)\) with left shifts \(U\), put
\[
 (T_c f)(x)=\sum_i c(x,i)v_i v_i^* f(xs_i),\qquad T=T_a,\quad A=T_1 .
\]
Then \(\sup_g\|T-U_g T U_g^*\|\le b^2\) and
\(\operatorname{dist}(T,U(G)')\ge\frac12\sqrt{n/k}-b^2\).
For integers \(n\ge2,r\ge1\), §4 supplies \(b=10,\ k=\lceil 2r\log(2n)\rceil\) with natural logarithm.

## Why it works

**CHECKED.** Keep parallel edges as separate coordinates. Analyze \(f(y)\) against the arriving \(v_i\), multiply by the mask and synthesize at each \(x\). The two maps have norm at most \(b\) for a mask with at most \(2r\) active labels at either end. The difference of two translated assignments is sparse on both sides by taking unions of ones at rows and zeros at columns. A single row of \(T\) and a single column of \(A-T\) also cost at most \(b^2\).

For invariant \(C\), the identity row of \(C\) and identity column of \(A-C\) each have Hilbert–Schmidt norm at most \(\sqrt k(b^2+\|T-C\|)\). Reindex the column by inversion. Adding these kernels gives the kernel of \(A\), of squared norm \(\sum_{s_i=s_j}|\langle v_i,v_j\rangle|^2\ge n\). This proves the distance bound. For a sequence with \(k=o(n)\) and bounded \(b\), the direct sum of the differences is a bounded cocycle. A bounded implementer would compress to uniformly close commutant approximations, a contradiction.

**PROVED** supply of assignments. If a \(d\)-term average of right shifts has norm \(\rho<1\), take all length-\(\ell\) words, \(n=d^\ell\), \(r=\lceil n\rho^\ell\rceil\). Between finite endpoint sets \(X,Y\) there are at most \(n\rho^\ell\sqrt{|X||Y|}\) edges. Match edges to \(r\) slots per endpoint by Hall and finite branching.

## Limits

**CHECKED.** On a finite group the endpoint counts give \(n\le2r\). The two sides must have complementary sparsity. Estimating the whole mask by row sparsity alone fails. I did not check induction to arbitrary groups.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. Haar averaging on the compact gauge group has a constant vector and cannot provide the contracting regular average used here.
- **ARGUED · Kadison similarity problem (2026-12-22), untested.** Test whether the triangular representation extends boundedly for the full group C*-norm. A uniform bound on individual group elements alone is insufficient.
