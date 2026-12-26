---
name: A bounded likelihood test on nested separators
does: Bounds endpoint dependence by a terminal information cost and the price of approximating one bounded function on each intervening shell.
use_when: Rare likelihood spikes make mutual information expensive and nearby separators share many irrelevant variables.
kind: decay-and-gaps
field: Statistical mechanics and information theory
status: conditional
checked: Codex — derived the transfer by hand and checked score identities, iteration and numerical implications in Lean
source: https://hexagonmath.org/2612.08313v1 §4.1, equation (7) motivates this extension. Local derivation in work/transfer.md §§2–5.
found: 2026-12-26
---

## Statement

CHECKED by hand, adaptation. Let \(X,B_1,\ldots,B_k,Y\) be a Markov chain in order on standard Borel spaces with \(k\ge1\) and \(I(B_k;Y)<\infty\). Use nats. Write \(P=P_{XY}\), \(Q=P_X\otimes P_Y\), \(L=dP/dQ\), and put
\[
 z_y(x)=\frac{L(x,y)-1}{L(x,y)+1},\qquad
 J=E_P z_Y(X)=\frac12 E_Q\frac{(L-1)^2}{L+1}.
\]
Generate records \(R=(R_i)\) from \(B=(B_i)\) independently of \(Y\) given \(B\). At a fixed **parameter** \(y\) use the unconditional reference law to form
\[
 S_i(y,b)=E[z_y(X)\mid B_i=b],\qquad
 f_i(y,r)=E[S_i(y,B_i)\mid R_i=r].
\]
With \(C=D(P_R\Vert\bigotimes_iP_{R_i})<\infty\),
\[
 kJ\le I(B_k;Y)+C+\sum_i E[S_i(Y,B_i)-f_i(Y,R_i)].
\]
If, given \(R_i\), the possible values of \(S_i(y,B_i)\) have diameter at most \(\delta_i(R_i)\) uniformly in \(y\), each summand costs at most \(E\delta_i\). A completely unresolved shell costs at most two. One can instead replace the entire correction after \(I(B_k;Y)\) by \(E_Y\log E_B\exp(\sum_i S_i(Y,B_i))\) using the marginal law of \(B\) inside.

## Why it works

CHECKED. For almost every fixed \(y\), \(E_X e^{z_y(X)}\le1\) because \(e^z\le1/(1-z)=(1+L)/2\). Conditional averaging twice preserves this upper bound by Jensen. Markov screening gives \(E S_i(Y,B_i)=J\). Entropy duality gives \(E f_i(Y,R_i)\le I(Y;R_i)\). Sum and use \(\sum I(Y;R_i)\le I(Y;R)+C\) and \(I(Y;R)\le I(Y;B_k)\). For the alternative use entropy duality just once on \(B\mid Y=y\).

CHECKED. With affinity \(a=E_Q\sqrt L\), one has \(1-a\le J\le2(1-a)\) by factoring the numerator. When \(P\) has density \(H(x,y)^2\) for a symmetric nonnegative Hilbert–Schmidt kernel with \(\int H^2=1\), the one-label comparison in the library's `label-recovery.md` gives \(a^4\le\operatorname{Tr}H^4\le a^{4/3}\). Thus small \(J\) tracks small log defect in both directions.

## Limits

The paper proves a Gibbs uniqueness argument. This bounded test is a separate adaptation. The error estimates still require information about the model. Encoding raw slices can make \(C\) large. The bounded test applies to the first group. Later groups must control the information on the right or supply another bound for it. The [finite family bound](packed-shell.md) replaces that information by an approximation cost. The probability and operator arguments are hand checks.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. [Four groups of separators](../work/2026-12-26/b02/transfer.md) give a sufficient target \(J\le1/6001\) per rectangle at even side. Price the oscillation of the projected test in the first group. Independent records with mean whole-shell failure probability at most \(1/24004\) suffice for its share if all other errors vanish. CHECKED. A single free transverse Gaussian mode violates the target. No uniform Wilson estimate is known here.
