---
name: A stopped sum of endpoint minors for transfer purity
does: Prices the full doubled-trace loss by partial two-slice probabilities, a crossing tail and the variance lost by recording.
use_when: Rare local observations can be priced on one periodic box but the complete four-endpoint table cannot be formed.
kind: decay-and-gaps
field: Sieve theory and transfer operators
status: conditional
checked: Codex derived the reduction and two rejection tests by hand. Eight algebraic checks were kernel-checked in work/SwapChecks.lean. Uniform Wilson costs are open.
source: https://doi.org/10.5281/zenodo.25648746 pp. 1–2 and Standalone.lean, PairBound.Law.tree. Original transfer using the library entries stopped-pairing.md and label-purity.md.
found: 2026-12-26
---

## Statement

**ARGUED · deduction from [stopped-record](stopped-record.md), not a theorem of the sieve paper.** On a probability space let \(K(x,y)\ge0\) be a nonzero real symmetric Hilbert–Schmidt kernel, \(Z=\int K(x,y)^2\,dx\,dy\) and \(\pi(dx\,dy)=K(x,y)^2\,dx\,dy/Z\). Draw two independent pairs \((x,y),(x',y')\) with law \(\pi\), giving \(P\). Interchange \(y,y'\) for \(Q\). With densities \(p,q\) on the four variables put
\[
 M=(P+Q)/2,\quad X=(p-q)/(p+q),\quad g=\mathbb E_M(X\mid\mathcal R),\qquad e^2=\mathbb E_M(X-g)^2
\]
using zero at \(0/0\). The record \(\mathcal R\) has finitely many coordinates, each a finite-valued function of **one** endpoint, with one designated empty value. Assign each coordinate a cost \(w_i>1\). A partial assignment \(S\) specifies nonempty labels on a subset, leaving everything else unrestricted. Let \(A,B,C,D\) be the resulting events on \(x,y,x',y'\), respectively, and \(w(S)=\prod_{i\in S}w_i\). Write
\[
 u_S=\pi(A,B)\pi(C,D),\qquad v_S=\pi(A,D)\pi(C,B).
\]
At budget \(T\ge1\), \(\partial T\) consists of assignments above \(T\) with every one-coordinate deletion at or below \(T\). Then
\[
 \Delta=\sum_{w(S)\le T}2^{|S|}|u_S-v_S|
       +\sum_{S\in\partial T}2^{|S|}(u_S+v_S),\qquad
 1-\frac{\operatorname{Tr}K^4}{Z^2}\le e^2+\Delta/2.
\]
The numerator is an operator power. An upper bound for \(e^2\) can use any trial function of the full record in place of \(g\). No independence across marks is assumed.

## Why it works

**CHECKED by hand.** Integration of \(\sqrt{pq}\) around the four-cycle gives \(\operatorname{Tr}K^4/Z^2\). Half the integral of \((\sqrt p-\sqrt q)^2\) is bounded by \(\mathbb E_M X^2\) since \((\sqrt p+\sqrt q)^2\ge p+q\). Orthogonal projection gives
\[
 \mathbb E_M X^2=e^2+\mathbb E_M g^2=e^2+(P g-Q g)/2 .
\]
Set \(g=0\) on unused records. It is bounded by one. Expand it one coordinate at a time as its empty value plus each nonempty indicator times the corresponding difference. Process in descending cost and stop as soon as the product exceeds \(T\). Each difference costs at most two in supremum norm. At a crossing, deleting the cheapest included coordinate suffices, hence so does any deletion. Unstopped terms are constants times indicators and cost the absolute determinant \(|u_S-v_S|\). Stopped terms still depend on later marks, so cost the sum of both probabilities. All needed probabilities use the short period.

**CHECKED · direct box budget.** Start at an even \(D^4\) and double one direction at a time. For step \(j=0,1,2,3\), let \(Z_j\) denote the partition function before the step, \(Z_4\) the last one. Use the symmetric nonnegative half-period kernel in that direction, with \(\operatorname{Tr}K_j^2=Z_j,\ \operatorname{Tr}K_j^4=Z_{j+1}\), at the same coupling throughout. Then
\[
 Z_4/Z_0^{16}=\prod_{j=0}^3(Z_{j+1}/Z_j^2)^{2^{3-j}}.
\]
These factors lie in \([0,1]\). The sufficient condition
\[
 \sum_{j=0}^3 2^{3-j}(e_j^2+\Delta_j/2)\le1/101
\]
gives a product at least \(100/101\) by \(1-ab\le(1-a)+(1-b)\), hence the target by \(\log(1+1/100)<1/100\). [Lean checks](../work/SwapChecks.lean) cover the square identity, determinant cancellation, projection and budget arithmetic and the example below. See [axioms](../work/swap-1.log). The measure and transfer arguments are by hand.

## Limits

Taking fewer marks only helps if the missing variance is controlled. A useful veto for a trial \(e^2\le\eta\) is any real \(H\in L^2(M)\) with \(\mathbb E_M(H\mid\mathcal R)=0\) and \(|PH-QH|^2>4\eta\,\mathbb E_M H^2\), by Cauchy–Schwarz. In the other direction, an accurate but dense encoding can make the crossing term enormous. Any full assignment above budget contains a crossing subset, so the sum over crossings without the powers of two already dominates the two overshoot probabilities.

## Tried on

- **CHECKED by hand · Yang–Mills, Wilson links (2026-12-26), pruning works, uniform estimate open.** For ordinary link marks, a restriction to forest edges on one slice has product Haar law independently of the other slice. Indeed independent vertex rotations at that time preserve the two-slice law. Integrate rotations from the leaves inwards, each step giving a fresh Haar edge. If both \(A,C\) involve forests, the two rows are proportional and the determinant vanishes. Likewise for \(B,D\). This does not erase the crossing term. A fine partition with one tiny Haar cell as the empty mark at each of \(N\) coordinates has all marks nonempty with probability at least \(1-N\delta\) under either law if every empty cell has mass at most \(\delta\). A budget excluding that full product fails when \(N\delta\) is small. This rules out the naive fine-link encoding.
- **CHECKED by hand · nonabelian records (2026-12-26), failed as a universal encoding.** Try commutator marks of based loops to distinguish nonabelian data. On a Haar row let \(h(x)\) be the sign of the real part of a simple loop holonomy. A single central link flip negates \(h\) almost surely and preserves all group commutators of loop products. For the test kernel \(K(x,y)=1+h(x)h(y)/10\) the eigenvalues are 1 and \(1/10\), all others zero. It is positive and gauge invariant. Under independent flips the averaged square is constant. Thus every such recorded law agrees after the swap, \(g=0\), while \(1-\operatorname{Tr}K^4/Z^2=200/10201>1/100\). The error term alone exceeds the target. This is a counterexample to automatic capture, not an identification of the Wilson kernel. Check center-sensitive loops as well as commutators before pricing the short intersections.
