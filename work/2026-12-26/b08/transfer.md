# A finite test for the four-dimensional torus

**ARGUED.** The useful question for [the spin paper](https://hexagonmath.org/pdf/2612.08195v1#page=79) is whether a positive Wilson representation can erase the distinction between two gluings with a uniformly bounded error. Its spin conclusion is Gaussianity. That conclusion supplies no mass gap here. The following is a proposed numerical test for a new coupling, with no claim of improved Wilson bounds.

## The observable

**CHECKED by hand.** At one common coupling, let \(Z_j\) be the torus partition function with the first \(j\) of four lengths doubled from \(D\). Use the untwisted Wilson weight and Haar probability. Suppose, as in the team's skeleton S12, that for each step \(j=0,1,2,3\) the positive transfer operator in the next direction has trace-class power \(A_j=T_j^D\) with \(\operatorname{Tr} A_j=Z_j>0,\ \operatorname{Tr} A_j^2=Z_{j+1}\). For the swap \(S(v\otimes w)=w\otimes v\) set
\[
 p_j=\frac{\operatorname{Tr}((1-S)(A_j\otimes A_j))}{2 Z_j^2}.
\]
In an eigenbasis only equal labels contribute to the swap trace. Hence \(2p_j=1-Z_{j+1}/Z_j^2\). It is the probability of **different** labels divided by two for two independent draws weighted by the eigenvalues, counting degeneracies. This gives
\[
 16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}[-\log(1-2p_j)] .
\]
If all four \(p_j\le1/3020\), the right side is at most \(30/3018<1/100\) by integrating \(1/(1-x)\). This identity includes multiplicities. An arbitrary total variation bound on local observables does not bound these four numbers.

## A sufficient experiment

**ARGUED.** Seek, separately for each rectangle, nested events \(E_i\) of unresolved gluing, with \(p_j\le P(E_{3000})\). On even rectangles a sufficient way to obtain it is an invariant successful exchange of the two midpoints off \(E_{3000}\) in the periodic pair. Then the [indicator case](../../../tools/replica-switch.md) and [trace affinity identity](../../../work/2026-12-26/b08/weighted.md) even give \(2p_j\le P(E_{3000})\). Domination must be proved in the actual trace law. In particular, discarding a region may erase the very winding information being tested. Work on one specified family, e.g. the common data and infinitely many indices of S1b in the team's skeleton §1. All stages must fit in one fixed physical size chosen before those indices.

**CHECKED by hand.** The [capped intersection bound](../../../tools/capped-intersections.md) would suffice with first and second moment constants \(9/10,200\), relative deletion loss at most \(1/32000\), and combined absolute mixing and late errors at most \(1/3000000\) per stage. Indeed \(81/20090-1/32000\ge1/250\). Thus
\[
 P(E_{i+1})\le(249/250)P(E_i)+1/3000000,\qquad
 P(E_{3000})\le(249/250)^{3000}+1/12000\le1/3020 .
\]
The stage count is sufficient and deliberately conservative. If good opportunities occur at only a fraction of scales, count only disjoint successful stages, and include the whole cost of skipping ahead. The spin paper proves its own estimates under spin hypotheses. No Wilson version of these assumptions is known from this reading.

## Fastest rejection

**CHECKED by hand.** A raw [two-loop switch](../../../tools/two-loop-coupling.md) on color entries fails at one Haar link. Writing the first row as \(a,b\), set \(A=E|a|^4,\ B=E|a|^2|b|^2\). Symmetry and normalization give \(A+B=1/2\). Invariance under the determinant-one rotation with first column \((1,1)/\sqrt2\) and phase invariance give \(4A=E|a+b|^4=2A+4B\). For \(U=\left(\begin{smallmatrix}a&b\\-\bar b&\bar a\end{smallmatrix}\right)\) the crossed contraction \(E[U_{11}U_{22}\overline{U_{12}U_{21}}]\) is \(-B=-1/6\). This computation concerns the bond integration coefficients before summing adjacent plaquettes. It does not rule out a positive grouped representation.

**ARGUED, open.** Test a grouped four-leg integral with actual boundary singlets. Keep the two possible gluings distinct through integration. Check positivity and equality of reversed weights, then prove the event dominating the antisymmetric probability. Stop if the switch requires a pointwise probability for each signed term, if two commuting holonomies get exactly the same uniform contraction with no further input, or if accumulated errors grow with the number of lattice sites. The first test applies only to this expansion, the latter two are diagnostics of the proposed proof. The weaker scalar and full-field conclusions are distinguished in [coverage](../../../coverage/2026-12-26.md).

## Scope of the check

**CHECKED.** [Checks.lean](../../../work/2026-12-26/b08/Checks.lean) with Lean 4.33.1, Std, one thread, 640 MB limit. Kernel log lists axioms. It checks rational implications for the two moment equations, one step and the iteration, and natural-number inequalities with denominators cleared for the cap, the geometric envelope and the final price. The rational recurrence uses an infinite sequence, which a finite one extends by zeros for nonnegative probabilities. The real algebra above is by hand. Haar invariance, the transfer identities, the log inequality, the existence of switches, the survival comparison and all model-specific bounds are outside the Lean check. The failed runs in lean-first.log through lean-fourth.log include an insufficient trial denominator 3001 and memory-limit errors on rational arithmetic. No failed output is used as proof.
