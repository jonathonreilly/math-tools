---
name: Charging the error of a tree recursion to two paths
does: Bound bias in a nonlinear recursion by overlaps of influence coefficients on its independent inputs.
use_when: Branches can share ancestors even though a single random pair of backward paths seldom meets.
kind: bound
field: Probability and belief propagation
status: proved
checked: CHECKED the independent-copy subtraction and the closed test class by hand. Finite-lift spectral and path estimates not replayed.
source: https://hexagonmath.org/2612.08116v1 §5, A two-path condition and Bias from cycles
found: 2026-12-26
---

## Statement

PROVED. For bounded real \(X,Y\) measurable in finitely many independent inputs let \(u_i,v_i\) bound their oscillations on changing input \(i\) alone. For \(Y'\) an independent copy independent of \(X\), and \(g\) twice continuously differentiable on a rectangle containing the ranges,
\[
 |E g(X,Y)-E g(X,Y')|\le\|\partial_{12}g\|_\infty\sum_i u_i v_i.
\]
For updates \(f(h+X+Y)\), \(0<r<1,\ |f'|\le r,\ |f''|\le M\), measure each marginal discrepancy from a tree recursion with independent child laws by the supremum of absolute expectation differences over tests \(|\varphi'|\le1,\ |\varphi''|\le C=\max(1,M/(r-r^2))\). The output discrepancy is at most
\(r(d_X+d_Y)+rC\sum_i u_i v_i\).

## Why it works

CHECKED. Resample the coordinates feeding \(Y\) one by one. In each difference also replace that coordinate in \(X\) by a third independent copy. The latter difference has mean zero. Subtracting makes a rectangle with sides bounded by \(u_i,v_i\). The mixed derivative of \(\varphi(f(h+x+y))\) and each pure second derivative are bounded by \(Cr^2+M\le rC\). Dividing a one-variable section by \(r\) therefore returns a valid test, paying \(r\) for each marginal.

In a two-input regular directed recursion with each arc used twice, take \(P\) the backward transition averaging the two children, \(H\) the initial input incidence, \(U_t=P^{t-1}H\), with initial oscillations at most \(2J H\). Then \(K_t=2J(2r)^{t-1}U_t\) bounds oscillations. The source assumes the average dot product of sibling rows of \(U_t\) is at most \((1+\log n)^6/n\) through \(\lceil\log_2 n\rceil\). With matching initial laws and \(2r>1\), summation gives mean bias \(O((1+\log n)^6(2r)^{2t}/n)\).

## Limits

No global independence of the branches is needed, but independence of primitive inputs is. The dynamics select a Bethe fixed point. They do not give the equilibrium Gibbs correlations. A large common influence can make the estimate vacuous.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Try it on a blocked update driven by independent innovations, charging only residual dependence after exact integration of short loops. CHECKED failure of the raw path-count premise on a periodic cubic lattice. Adjacent directions from one vertex can reach the same opposite plaquette corner in two steps with probability bounded below independently of volume. This defeats a vanishing overlap bound for vertex inputs. Test whether the first retained block still has a fixed weighted overlap. An abelian comparison must fail somewhere else.
- Ising uniqueness on locally tree-like graphs · ARGUED. The immediate test is whether the weighted overlap sum stays small up to the required iteration depth.
