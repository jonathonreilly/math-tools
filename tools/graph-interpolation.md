---
name: Layered interpolation on the graph of a Taylor quotient
does: Construct an auxiliary polynomial in an actual high-power ideal with an arbitrarily large order-to-degree ratio.
use_when: Every normalized boundary branch sees a pole after dividing a common truncation by the small parameter.
kind: construction
field: Diophantine geometry
status: proved
checked: CHECKED by Codex via the local pole obstruction, layer recurrence and dimension inequality. Effective elimination and the global height descent not audited.
source: Two arguments, graph and layers https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quaternionic-Division-Points-on-Curves-in-the-Siegel-Threefold-September-24-2026/build/sections/02-interpolation.tex#L400-L600 | Interpolation proof, graph and actual ideal https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/09-interpolation-proof.tex#L346-L561 | Product formula, lifting the target https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/09-interpolation-proof.tex#L611-L696
found: 2026-12-26
---

## Statement

PROVED. Work over \(\overline{\mathbb Q}\) in fixed ambient dimension. Let \(W\) be affine irreducible of dimension \(k\ge1\) with coordinates \((a,U)\) and \(a\) nonconstant. Let \(m\ge1\), \(F=\sum_{j<m}a^je_j(U)\), with polynomial coefficients \(\deg e_j\le C(1+j)\) for all \(j\ge0\). Suppose
\(\operatorname{ord}_D F<m\operatorname{ord}_D a\)
on every prime divisor in the normalization over the components of \(a=0\). Let \(W'\) be the affine closure of the graph \(q=F/a^m\) on \(a\ne0\). Let \(I\) be any given finitely generated ideal with zero set \(W'\).

For any integer \(c\ge1\) there are \(L\ge1,n=cL\) and \(P\) of degree at most \(L\), nonzero on \(W'\) in the sense of not vanishing identically, such that
\[
 P\in (I,a^n,F_n),\qquad F_n=q+\sum_{j=0}^{n-1} a^j e_{m+j}(U).
\]
For fixed variable count, \(L\) and the certificate degrees can be taken polynomial in \(c,m,C\), the generator degrees and their number. The paper bounds logarithmic coefficient heights polynomially in these sizes times one plus the joint affine height of the generators and the coefficients used in \(F_n\).

## Why it works

Over each generic boundary branch the reciprocal of \(q\) is regular and zero. A finite graph value would contradict \(q(1/q)=1\) on the lifted graph closure. Finite normalization therefore makes the **projected** boundary have dimension at most \(k-2\). Imposing \(q=-e_m(U)\) fixes the fiber, so \(J=(I,a,q+e_m)\) also has zero set of dimension at most \(k-2\), empty for a curve.

Start at layer zero with \(P\). At layer \(i\), impose zero normal form of the residual \(D_i\) modulo \(J\) using degree-compatible division. Write it as a sum of \(I\)-terms, \(aA_i\), and \((q+e_m)H_i\). Record the first with factor \(a^i\), move \(A_i\) one layer forward, and use
\[
 a^i(q+e_m)H_i=a^iF_n H_i-\sum_{1\le j<n}a^{i+j}e_{m+j}H_i .
\]
Move those negative terms to the indicated layers. At or beyond \(n\), record a multiple of \(a^n\). This is linear in the starting coefficients. Fixed division overhead and linear coefficient growth give \(\deg D_i\le L+Bi\). If the initial ideal generators have degrees at most \(G\), a standard monomial has at most \(k-2\) variables with exponent \(\ge G\), or their coordinate space would contradict the dimension bound. Thus conditions cost at most \(B'n(1+L+Bn+B)^{k-2}\) for polynomial \(B,B'\) in the input sizes, zero for the empty cut. For \(n=cL\), take \(L>k!B'c(2+Bc+B)^{k-2}\) when \(k\ge2\). This beats the \(\binom{L+k}k\) independent restrictions from generic linear coordinates. Solve for the whole certificate by coefficient comparison to bound heights.

## Limits

For \(F=u,m=1,W=\mathbb A^2\) the graph \(aq=u\) has an entire boundary line. Omitting the extra equation loses a dimension. Replacing membership by radical membership loses the power \(n\). At a target where the full series vanishes, \(q\) is minus the normalized tail, so \(F_n\) is small. To force \(P\) to vanish there, selected-place bounds for \(U,q\) must be cheap compared with \(n\sum w_v\log|a|_v^{-1}\). Nonidentity must persist on every smaller variety reached after projecting a cut. See [order bound](ordinary-jet-order.md).

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). With \(a\) the cutoff, first ask for fixed-dimensional algebraic data and exact vanishing at enough places. A real asymptotic expansion provides neither.
- Effective unlikely intersections (2026-12-26, ARGUED, untested). Use when many good-reduction disks supply one relation. Try to find a boundary branch carrying an actual identity before spending effort on the order estimate.
