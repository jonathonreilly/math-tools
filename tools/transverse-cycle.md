---
name: Joining matrix blocks while retaining transverse directions
does: Translate one free letter along a cycle to make the constant generate a full matrix algebra and keep independent tangents modulo inner variations.
use_when: Use when diagonal blocks are already separated by polynomial evaluations and a new perturbation connects them.
kind: construction
field: Central simple algebras
status: proved
checked: Codex checked the rank increase and generalized the first support to a strongly connected graph.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §12, derivatives of relations, generic blocks and translation
found: 2026-12-28
---

## Statement

**PROVED** for 11 equal blocks and supports \(1,2\) and \(3,4\) modulo 11. **CHECKED** in this form. Let \(E\) have characteristic zero, \(N=mn\), \(m\ge2\), and let \(Y(s,t)\) be a finite tuple of \(N\times N\) matrices of series in two free letters commuting with coefficients. Its constant \(C=\operatorname{diag}(C_i)\) generates the full product of \(m\) copies of \(M_n(E)\). Let \(A,B\) be the linear coefficient tuples of \(s,t\). For the edge \(j\to i\) call a coefficient transverse if its \(ij\)-tuple is outside
\[
 \{C_iT-TC_j:T\in M_n(E)\}.
\]
Assume the transverse off-diagonal edges of \(A\) contain a strongly connected directed graph on all vertices. Require a transverse off-diagonal edge of \(B\) where \(A\) has zero class. Then \(Y(\gamma,0)\) generates \(M_N(E((\gamma)))\), and the linear coefficients of \(Y(\gamma+s,t)\) are independent modulo \(\{[T,Y(\gamma,0)]\}\) over this field.

## Why it works

Let \(I\) be the kernel of polynomial evaluation at \(C\). Its derivative in the \(A\) direction has image a bimodule over the product. If one transverse edge were missed, the derivative on that edge would factor through the product as a derivation. Differentiating commutation with the central vertex idempotent \(e_i\) gives \(\delta(a)=a_iT-Ta_j,\ T=\delta(e_i)\), a contradiction. Project using the endpoint idempotents. A nonzero bimodule in a full matrix block contains the entire block. Dividing these relations evaluated at \(Y(\gamma,0)\) by \(\gamma\) recovers the blocks modulo \(\gamma\). Composing paths gives all matrix units. Independent reductions lift.

**CHECKED.** The original inner columns have rank \(N^2-m\). For scalar blocks \(c_i I\), divide \([c,Y(\gamma,0)]\) by \(\gamma\) to get \([c,A]\) on reduction. This adds \(m-1\) ranks since adjacent scalars must agree in the kernel. If \(uA+vB\) is in this enlarged inner space, the extra edge forces \(v=0\), then \(u=c_i-c_j\) along each transverse edge of \(A\). Summation around any directed cycle gives \(u=0\). This exhibits \(N^2+1\) independent columns upstairs including both tangents. All higher coefficients may be arbitrary.

**PROVED — obtaining the edges.** For a generating tuple \(X_0\) of a central simple algebra \(D\) and two independent classes of directions modulo inner variations, the image of the derivatives of its polynomial relations is \(D^2\). It is a bimodule \(D\otimes V\) since left and right multiplication generate all endomorphisms. A missing direction would descend to a derivation of \(D\), necessarily inner. At small independent generic matrix inputs of size \(b\), dividing two such relations by the small parameter recovers the two input matrices. The generic blocks are distinguished by traces. At reduction the combined inner and arrow rank is \((d^2+1)b^2\) for \(d=\deg D\), while the inner rank upstairs is at most \(d^2b^2\). Thus generic arrows retain transverse classes.

## Limits

The graph must give directed paths for multiplication. A connected graph oriented acyclically may generate only triangular matrices. The cycle argument needs a cycle length nonzero in the field. The proof works over formal Laurent series and gives no numerical conditioning. I did not independently construct the division algebra giving all these coordinates simultaneously.

## Tried on

- **Yang–Mills (2026-12-28), failed as a quantitative argument.** The commutator quotient resembles removal of gauge directions. On a cycle the derivative on scalar vertices is a discrete gradient. Its least positive singular value is \(2\sin(\pi/m)\) in the unweighted norm, so rank survives as a uniform estimate fails.
