---
name: Product of missed exchanges on periodic slabs
does: Bounds a doubled-period trace loss by a sharper single-slab moment on two ordinary independent loops.
use_when: One can compare the two matchings across a thick slab but cannot control worst boundary conditions or joint failures.
kind: decay-and-gaps
field: Positive transfer kernels
status: conditional
checked: Codex derived the parity average and general bound by hand. Lean 4.37.1 verified the four-slab orbit inequality, strict finite test and observation threshold in work/Slab.lean and work/Veto.lean.
source: Local extension of LIBRARY slab-switch-product. Inspiration from https://arxiv.org/pdf/2612.37304 §7.1 pp. 63–65 and https://arxiv.org/pdf/2612.37343 §2 pp. 9–11. Derivation below.
found: 2026-12-29
---

## Statement

CHECKED · local extension. The papers supply reflection and reversible exchange ideas. This trace inequality is a separate derivation.

Take \(m\ge2\) bounded, strictly positive measurable kernels \(K_i\) on one probability space with its reference measure. Compose by integration. For \(M=K_1\cdots K_m\), write \(Z=\operatorname{Tr}M,\ Z_*=\operatorname{Tr}M^2\) as cyclic integrals. Sample two independent periodic loops of length \(m\), each with density \(\prod_i K_i(x_i,x_{i+1})/Z\), indices cyclic. On edge \(i\) put
\[
a_i=K_i(x_i,x_{i+1})K_i(x'_i,x'_{i+1}),\quad
b_i=K_i(x_i,x'_{i+1})K_i(x'_i,x_{i+1}),\qquad
r_i=(1-b_i/a_i)_+ .
\]
Then with \(F_m(r)=2r^m/((2-r)^{m-1}+r^{m-1})\),
\[
1-Z_*/Z^2\ \le\ E\prod_i r_i\ \le\
\frac1m\sum_i E F_m(r_i)\ \le\ \frac1m\sum_i E r_i^m .
\]
The first bound is the previous library test. The middle bound is the improvement. It is exact as a bound on the product on a compatible orbit with all absolute contrasts equal. For identical slabs just evaluate one edge. In particular
\[
F_4(r)=\frac{r^4}{1+3(1-r)^2}.
\]
Thus the improvement is strict on every nontrivial four-slab edge with positive probability of \(0<r<1\). The full joint product can still be better.

CHECKED · test without kernel evaluations. For four slabs observe any finite-valued function of each endpoint separately in one ordinary loop. From the joint table \(p\) on each interval form
\[
v_i=\tfrac12\sum_{a,b,c,d}|p_{ab}p_{cd}-p_{ad}p_{cb}|.
\]
If \(s=\tfrac14\sum_i E F_4(r_i)\le 1/1501\), necessarily \(\tfrac14\sum_i v_i\le4/25+90s<11/50\). This condition can reject the moment test even if the true trace loss is small.

## Why it works

CHECKED. Average the unnormalized integrals over the \(2^m\) ways of swapping the two replicas at vertices. Each edge orientation pattern with an even number of crosses occurs twice. One preset cross gives the odd patterns, whose integral is \(Z_*\). This counting uses group actions with multiplicity, so coincident endpoints cause no problem. Dropping each common mass \(\min(a_i,b_i)\) leaves a single preferred orientation per untied edge. Indeed the even minus odd unnormalized sum is \(\prod_i(a_i-b_i)\). The ordinary residual product contributes its positive part. This proves the first inequality. It also shows that a tie or odd preferred parity makes the residual product zero on the entire orbit.

Consider an orbit with even preferred parity and no ties. Rename its preferred orientations as straight. Write \(h_i=|a_i-b_i|/(a_i+b_i)\), \(H=\prod_i h_i\). Divide each pair by its arithmetic mean. The two weights become \(1\pm h_i\). Summing over even patterns gives \(2^{m-1}(1+H)\) by adding the expansions of the sum and difference products. Conditional on this orbit under the ordinary loop law,
\[
E[\prod_i r_i\mid\text{orbit}]=\frac{2H}{1+H},\qquad
P(i\text{ preferred}\mid\text{orbit})=
\frac{(1+h_i)(1+H/h_i)}{2(1+H)}.
\]
Here conditioning just means the displayed finite weighted average. At preference \(r_i=2h_i/(1+h_i)\), otherwise zero. Thus the average of the new local costs is
\[
\frac{2}{1+H}\frac1m\sum_i
(h_i+H)\frac{h_i^{m-1}}{1+h_i^{m-1}} .
\]
As a function of \(\log h_i\le0\) the summand is a product of nonnegative increasing convex functions. For the second factor, its second derivative has sign \(1-h_i^{m-1}\). Jensen at \(H^{1/m}\) gives exactly \(H\) inside the average. Finally the denominator of \(F_m\) is at least two by convexity. This proof uses the closing parity constraint before applying the one-edge estimate. Direct Hölder on the raw misses gives only the last expression.

CHECKED · bridge option retained. Any computable \(0\le C_i\le\min(a_i,b_i)\) gives the upper replacement \(r_i\le1-C_i/a_i\), and \(F_m\) is increasing on \([0,1]\) by the formula or differentiation. For \(K_i=LR\), put \(f(z)=L(x,z)R(z,y)\), \(g(z)=L(x',z)R(z,y')\) on that edge. Then \(C_i=(\int\sqrt{fg})^2\) works by Cauchy–Schwarz in both orientations. If the positive factors are bounded above and away from zero for the given system, \(J=-\log(C_i/a_i)=\int_0^{1/2}(E_{s+1/2}-E_s)\log(g/f)\,ds\), with expectations against normalized \(f^{1-s}g^s\). This follows by differentiating the log normalizer. Use \(F_m(1-e^{-J})\). A tighter upper estimate on the miss is always allowed.

CHECKED · proof of observation test. Binning decreases total variation. Before binning the paired endpoint density is proportional to \(a_i c\), with \(c\) the return product across the complementary three slabs. Swapping gives \(b_i d\) for the exchanged return product \(d\). The positive density difference integrates to at most \(E r_i+E(1-d/c)_+\). Given the endpoints, averaging over the two internal swaps on the return path bounds the last miss by the conditional mean of \(\prod_{k\ne i}r_k\), using the same even-minus-odd identity. AM–GM and averaging the four intervals bound the total by the average of \(E(r_i+r_i^3)\). On \([0,1]\), \(r+r^3\le4/25+90F_4(r)\). See the [sum of squares and separation example](../work/transfer.md) in §3.1 and the [Lean calculation](../work/Veto.lean).

## Limits

CHECKED · strict test. On two fair signs take \(K(x,y)=1+xy/11\), four equal slabs. The single-loop adjacent density is \(1+zxy\) relative to two fair signs, where \(z=(11^{-1}+11^{-3})/(1+11^{-4})=671/7321\). The sole positive miss is \(11/36\) with probability \((1+z)^2/8\). Therefore \(E F_4(r)<1/1501<E r^4\). The true loss is \(2\cdot11^4/(11^4+1)^2\). The example separates sufficient moment tests. The old full product test remains valid.

CHECKED · multiplicity obstruction retained. For \(n\) independent coordinates with the same sign kernel but strength \(u=n^{-1/4}\), take \(m=12\). The ratio \([(1+u^{24})/(1+u^{12})^2]^n\) tends to one. Yet \(E\min(1,b/a)\le E\sqrt{b/a}\le[(1-u^2/2)(1+u^{11})^2/(1+u^{12})^2]^n\to0\). To see the last bound, bound the two return kernels by \(1+u^{11}\), then integrate the square root of both pairings. Coincident starting signs give one, opposite signs give \(1-u^2\). Thus even the improved local price tends to one. Blocking before computing the minimum can help. For two consecutive edges the composed difference is the integral of the product of positive residuals minus the product with exchanged final outputs, by flipping the intermediate pair. Its positive part is bounded by the first product integrated. At two identical symmetric slabs the preferred parity is always compatible and the product bound is exact.

CITED. The library variant slab-switch-product-2026-12-25-b20 reports microscopic Wilson obstructions. I did not replay them. The comparison above requires no claim about their scope.

CHECKED · Lean scope. [Slab.lean](../work/Slab.lean) proves parity for lists and the four-slab polynomial comparison on a preferred even orbit over a linearly ordered commutative ring, given geometric means, plus reparameterization, threshold arithmetic and the cleared integer example. [Kernel log](../work/kernel.log). Integration, arbitrary \(m\), real exponentials, logarithms and the Wilson law are hand arguments.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), open. On each of the four successive rectangular doublings take \(K=T^{D/4}\) in the direction to double when \(4\mid D\). A uniform \(E F_4(r)\le1/1501\) suffices. The physical thickness, all spectral multiplicities and the original loop law are retained. For other sides use four unequal positive lengths summing to \(D\) when \(D\ge4\), averaging the four costs. The previous moment bound suffices too. Test a thick integrated slab before multiplying local bounds. If \(P(r\ge1/2)>28/1501\) then \(F_4(1/2)=1/28\) already rules out that one-edge certificate for equal slabs. This does not reject the pressure estimate. See [transfer tests](../work/transfer.md).
- CHECKED · Yang–Mills rejection test (2026-12-29), derived but not measured. For four equal intervals a common binary endpoint table with absolute covariance of the two \(\pm1\) records at least \(11/25\) rules out the sufficient moment budget. The covariance is twice the signed version of \(v_i\). This test uses population probabilities. Sampling requires uncertainty control.
- CHECKED · Reversible chains (2026-12-29), worked on the two-state kernel above. A product of many weakly dependent coordinates can defeat this criterion even with high long-period purity.
