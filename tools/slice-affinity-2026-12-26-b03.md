---
name: Purity from conditional Hellinger losses and stopped copies
does: Compare a fourth-trace defect in both directions to a stopped sum of conditional bit agreements with bounded likelihood weights.
use_when: A cut has many boundary coordinates or rare labels that make full mutual information or raw second moments too costly.
kind: decay-and-gaps
field: Transfer operators and information theory
status: conditional
checked: CHECKED by Codex by hand and in Lean for the finite tree and scalar comparison. The Wilson bound is open
source: https://hexagonmath.org/2612.08293v1 §6 for conditional copies. New derivation below extends LIBRARY slice-affinity.md. Lean in ../work/Stopped.lean
found: 2026-12-26
---

## Statement

CHECKED extension. The paper supplies the conditional-copy idea. The stopping rule, purity comparison and constants below are separate. Let \(K\ge0\) pointwise be a nonzero real symmetric Hilbert–Schmidt kernel on a standard Borel probability space \((E,\mu)\). Define
\[
 P(dx,dy)=K(x,y)^2\,d\mu(x)d\mu(y)/\|K\|_{HS}^2,\quad
 m=P_X=P_Y,\quad Q=m\otimes m,\quad L=dP/dQ,\quad
 B=\operatorname{Tr}K^4/(\operatorname{Tr}K^2)^2 .
\]
Trace powers are operator powers. Discard zero marginal rows. Keep \(X\) and reveal \(Y\) by binary splits that halve **marginal** mass at every node and generate \(Y\) in the limit. For atoms append independent uniform randomness to \(Y\) under both laws and split the enlarged coordinate (equivalently use consecutive intervals of lengths equal to atom probabilities). At depth \(j\), \(L_j=E_Q[L\mid X,Y_{\le j}]\), \(L_0=1\). Stop at \(\tau=\inf\{j:L_j\notin(1/8,3)\}\). At a live node take two conditionally independent signs \(Z,Z'\in\{-1,1\}\) for the next bit under **P given the same X and prefix**. Write \(f_j=E_P[Z\mid X,Y_{\le j}]\). Define
\[
 S=\sum_{j\ge0} E_P[1_{\tau>j} L_j ZZ']
   =\sum_{j\ge0} E_Q[1_{\tau>j} L_j^2 f_j^2].
 \qquad \boxed{ S/24\ \le\ 1-B\ \le\ 3S. }
\]
Each sign product refers to a fresh pair at the indicated depth. Signed samples have nonnegative conditional mean. The sum is order dependent but these constants are universal. A finite truncation supplies the lower bound only unless the reveals are complete or the tail is controlled.

**Equivalent form for estimates.** For a cell \(C\) in the reveal tree with equal halves \(C_+,C_-\), define \(w_C=(1_{C_+}-1_{C_-})/\sqrt{m(C)}\) and \(R w(X)=E_P[w(Y)\mid X]\). Let \(G_C\) be the starts \(X\) for which all prefix ratios \(P(Y\in C'\mid X)/m(C')\), down to and including \(C\), stay inside \((1/8,3)\). Then
\[
 S=\sum_C\|1_{G_C}R w_C\|_{L^2(m)}^2 .
\]
Indeed \(R w_C=\sqrt{m(C)}\,L_C f_C\). This form asks for bounds on individual signed differences of cell masses. It avoids sampling a second conditional draw. Dropping all the indicators restores the unrestricted squared likelihood cost by the Haar expansion, possibly infinite.

**Sharper single-observation test.** For any \(|g(Y)|\le1\), write \(u(X)=E_P[g(Y)\mid X]\). For any nonconstant real \(H(X)\in L^2(m)\),
\[
 \frac{\operatorname{Cov}_P(H(X),g(Y))^2}{\operatorname{Var}_m H}
 \le \operatorname{Var}_m u \le 2(1-B).
\]
This uses only the short-period joint distribution on the left. For a fair first sign \(g\), the middle quantity is the first summand of \(S\).

## Why it works

**CHECKED · Tree.** Under \(Q\) the children have likelihoods \(l(1\pm f_j)\), equally likely. Their mean squared change is \(l^2 f_j^2\). Thus the partial sum through depth \(n-1\) equals \(E_Q(L_{\tau\wedge n}-1)^2\) by orthogonality. Stopping caps the child at six. On a stopped leaf write \(l\) for its mean likelihood and \(h=E_Q[(\sqrt L-1)^2\mid\text{leaf}, X]\). Then
\[
 (\sqrt l-1)^2\le h\le1+l,\qquad (l-1)^2\le12h,\qquad 2h\le3(l-1)^2 .
\]
The first pair is conditional Jensen and nonnegativity. For the second use \((1+\sqrt6)^2<12\) and \(2(1+l)\le3(l-1)^2\) at exits. On a final non-exit leaf \(L=l\) so use the exact square. For finite horizons use \(L_n\) in place of \(L\) throughout this leaf argument. Average, then pass to the limit using \(L_n\to L\) in \(L^1(Q)\) and \((\sqrt u-\sqrt v)^2\le|u-v|\). Thus \(S/12\le D=E_Q(\sqrt L-1)^2\le3S/2\).

**CHECKED · Four-cycle.** Let \(k=\sqrt L\) on the marginal space, \(A=E_Q k=1-D/2\). Each row and column has unit \(L^2(m)\) norm. Marginal factors cancel in the integral of \(k(x,y)k(x',y)k(x',y')k(x,y')\), leaving \(B\). The constant-vector matrix element \(A\) is bounded by the operator norm, whose fourth power is at most \(B\). Conversely fix \(x,y\). The other three factors integrate to the pairing of a unit row with the operator applied to a unit column, at most one since the Hilbert–Schmidt norm is one. So \(A^4\le B\le A\). This gives \(D/2\le1-B\le2D\).

**CHECKED · Single observation.** Replace \(Y\) by a random sign of conditional mean \(g(Y)\). Each row becomes a binary law with square-root vector \((\sqrt{(1+u)/2},\sqrt{(1-u)/2})\). Row affinities can only increase by Cauchy–Schwarz applied separately to the two weighted integrals. Squaring their new inner products and averaging independent rows gives
\[
 2B\le 1+(E_m u)^2+(E_m\sqrt{1-u^2})^2
 \le 2-\operatorname{Var}_m u .
\]
Use conditional expectation and Cauchy–Schwarz for the covariance bound. A uniform binary pair with joint masses \((1+cxy)/4\) for signs \(x,y\) attains equality for \(H(x)=x,\ g(y)=y\).

**Original comparison retained.** For independent \(x,x'\sim m\) let \(A_i\) be the affinity of the first \(i\) reveals of their conditional row laws. Then \(A_0=1\), \(B=E A_\infty^2\) and \(1-B=\sum_i E[(A_{i-1}+A_i)(A_{i-1}-A_i)]\). The decrement is the next conditional affinity deficit averaged against the geometric mean of the two prefix laws, by factoring densities. This also works for arbitrary coordinate reveals. For smooth next densities \(p,q\) on a compact group, put \(\nu=(p+q)/2,\ b=(p-q)/(p+q)\). The deficit lies between \(\frac12 E_\nu b^2\) and \(E_\nu b^2\) by the square-root identity. If this contrast satisfies a Poincaré bound with constant \(C\), its upper cost is \(C E_\nu[(1-b^2)^2|\nabla\log(p/q)|^2]/4\).

## Limits

CHECKED. In [Stopped.lean](../work/Stopped.lean) the finite binary tree is inductive. Leaf Jensen and flux bounds are hypotheses. The kernel proves the two inequalities by induction, the bit split identity, the scalar implication from the affinity bounds and the per-axis threshold. [Axiom report](../work/stopped.log). [FirstBit.lean](../work/FirstBit.lean) checks the binary overlap identity, the implication from the averaged inequalities, the rejection threshold and the four log weights. [Axiom report](../work/first-bit.log). No measure theory, operator inequalities, Wilson action or continuum passage was formalized.

**Stress test.** Give the diagonal joint law \(X=Y\) masses \(1-\epsilon\) and \(N\) copies of \(\epsilon/N\). This is a squared diagonal kernel. Then \(1-B=2\epsilon-\epsilon^2(1+1/N)\), so \(S\le48\epsilon\) uniformly. Yet \(I(X;Y)\ge\epsilon\log N\), and \(E_Q(L-1)^2=N\). Thus stopping buys something over either unrestricted cost. Conversely \(m\) independent balanced bit pairs of correlation \(m^{-1/2}\) have \(B=(1-1/(2m))^m\) by the two row affinities. Vanishing single-bit bias alone is insufficient. A signed kernel or an unbalanced split invalidates the four-cycle or overshoot argument, respectively.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Use an even side \(D\) with \(K=T^{D/2}\) in each of four successive rectangular doublings at the same coupling, choosing the next still-short axis for time. Then \(B=Z_{\rm next}/Z_{\rm current}^2\). If each \(S\le1/4503\), then \(1500(1-B)\le B\) and \(-\log B\le(1-B)/B\le1/1500\). The four weights \(8,4,2,1\) give \(1/100\). Try revealing the sign of a winding fundamental trace first when center symmetry makes it fair, followed by gauge-invariant loop data split at conditional marginal medians. Complete the generating sequence. The first term is the squared conditional bias averaged over the opposite cut. Any finite partial sum above \(1/4503\) rejects this sufficient test on that rectangle, not the box estimate. With weight \(w\), a partial sum \(>24/(100w)\) excludes the box estimate itself because \(-\log B\ge1-B\). This reduction is group-blind. A positive result still needs non-Abelian input and summability at fixed physical size through refinement.
- SU(2) short-period rejection test (2026-12-26) — CHECKED as a conditional inequality. In the first rectangle take \(g\) to be the sign of the trace of a straight spatial winding loop and \(H\) the same sign halfway around the time circle. Flipping all links in that spatial direction through a fixed transverse periodic seam multiplies the winding holonomy by \(-I\) but touches each plaquette an even number of times. Haar invariance and the positive finite Wilson density give mean zero and variance one (the trace-zero event is Haar-null). Thus \(|E_P Hg|>1/20\) would give \(8(1-B)>1/100\), vetoing that box even with no data from the other three shapes. Untested on the calibrated trajectory. Small correlation gives no upper bound on the unseen modes.
- Reversible Markov chains — Use stopped conditional draws when many rare communicating classes make the entropy of the class label large.
