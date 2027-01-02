---
name: Random thinning of exceptional tensor sites
does: Preserves multiplicative projection loss when orthogonality may fail on a bounded set of sites per summand.
use_when: Many orthogonal sectors lose norm under local averaging, but their projections can interfere.
kind: decay-and-gaps
field: Spectral self-affine measures
status: proved
checked: Codex derived optimized weights and a matching exponential example by hand. Lean checked the finite weights for half-loss sites.
source: https://arxiv.org/pdf/2612.36826v1 Lemma 5.6, (5.9)–(5.10) and Proposition 5.7, pp. 34–36
found: 2026-12-28
---

## Statement

PROVED for \(p=1/2\), abstracted from the summation in Proposition 5.7. CHECKED for \(0<p<1\). In \(\mathcal H=H_0\otimes\bigotimes_{s\in J}H_s\) with finite \(J\), take orthogonal projections \(P_s\) acting on the indicated factors and put \(P_T=\prod_{s\in T}P_s\). Let \(f=\sum_x f_x\) be a finite orthogonal sum. Require

1. \(f_x=\sum_{E\subseteq J,\ |E|\le R} f_{x,E}\) with \(\|\sum_E d_E f_{x,E}\|\le C\max_E|d_E|\|f_x\|\) for all scalar weights.
2. For \(s\notin E\), the factor at \(s\) of \(f_{x,E}\) lies in a closed subspace \(W_{x,s}\subseteq H_s\) (tensor subspace). At least \(h\) sites per \(x\) satisfy \(\|P_s|_{W_{x,s}}\|^2\le1-\epsilon\), \(0<\epsilon\le1\).
3. For \(x\ne y,\ T\cap(E\cup F)=\varnothing\), \(P_T f_{x,E}\perp P_T f_{y,F}\).

Then
\[
 \|P_Jf\|^2\le C^2(1-p)^{-2R}(1-p\epsilon)^h\|f\|^2 .
\]

**CHECKED · Refinement derived here.** Suppose \(h\ge1,\ 0<\epsilon<1,\ 0\le\rho=R/h<\epsilon\), with integer \(R,h\). Under the same three hypotheses,
\[
 \|P_Jf\|^2\le \chi C^2 e^{-hD(\rho\|\epsilon)}\|f\|^2,\qquad
 D(a\|b)=a\log(a/b)+(1-a)\log((1-a)/(1-b)).
\]
Use \(0\log 0=0\). Take \(\chi=\pi/2\) in general. Take \(\chi=1\) if at each \(x\) there is a common weak limit representation \(f_{x,E}=\mathrm{w}\!-\!\lim_j U_j Q_{j,E} V_j f_x\) with mutually orthogonal projections \(Q_{j,E}\) at each \(j\) and \(\|U_j\|\|V_j\|\le C\). This is the construction on p. 34. Orthogonal components within each sector also suffice with \(C=1\).

## Why it works

CHECKED. Select \(T\) by independent Bernoulli \(p\) coins. Put \(F_x=\sum_{E\cap T=\varnothing}(1-p)^{-|E|} f_{x,E}\). Each coefficient has mean one. Since \(P_JP_T=P_J\), Jensen bounds the left side by \(\mathbb E\sum_x\|P_TF_x\|^2\) using 3. Condition 1 caps the squared norm before projection by \(C^2(1-p)^{-2R}\|f_x\|^2\). On each selected good site the entire retained vector lies in the good space. Independence averages the product of losses.

PROVED in the source. A way to verify 3 is stability in orthogonal sectors under arbitrary local endomorphisms of the respective \(W\)'s away from exceptions, with some pair of nonorthogonal outputs available at each selected site for each sector pair. Apply rank-one maps with arbitrary input functionals and those outputs. Their nonzero product overlap forces the contracted remainders orthogonal.

**CHECKED · Optimize the second moment.** Fix \(h\) good sites \(B_x\) per sector. Keep the same random set \(T\) for every sector. Write \(q_T=\Pr(T)\), \(\ell_x(T)=(1-\epsilon)^{|B_x\cap T|}\). For each component use
\[
 Z_{x,E}=\mathbb E\frac{1_{E\cap T=\varnothing}}{\ell_x(T)}
 =(1-p)^{|E|}\left(1+\frac{p\epsilon}{1-\epsilon}\right)^{h-|E\cap B_x|},
 \qquad c_{x,E}(T)=\frac{1_{E\cap T=\varnothing}}{Z_{x,E}\ell_x(T)}.
\]
The mean is one. Among weights vanishing on forbidden sets with that mean, Cauchy–Schwarz gives minimum cost \(\mathbb E\ell_x c_{x,E}^2=1/Z_{x,E}\). Jensen and 3 again apply with \(F_x(T)=\sum_E c_{x,E}(T)f_{x,E}\). By 2 the cost for sector \(x\) is bounded by
\[
 \mathbb E\ell_x\|F_x\|^2=\sum_T\left\|\sum_E b_E(T)f_{x,E}\right\|^2,\qquad
 b_E(T)=\sqrt{q_T\ell_x(T)}\,c_{x,E}(T).
\]
Each real vector \(b_E\) has squared norm at most
\[
 M^2=(1-p)^{-R}\left(1+\frac{p\epsilon}{1-\epsilon}\right)^{-(h-R)}.
\]
In the weak limit representation, bound \(U_j\) first. Orthogonality gives a sum of \(\|b_E\|^2\|Q_{j,E}V_jf_x\|^2\) before that multiplier. Weak lower semicontinuity gives the bound \(C^2 M^2\|f_x\|^2\) in the limit.

With just 1, extend \(b_E/M\) to a real unit vector \(u_E\) by appending one coordinate. For a standard Gaussian vector \(g\) in this enlarged space put \(S=\sum_E\operatorname{sign}(g\cdot u_E)f_{x,E}\). Condition 1 gives \(\|S\|\le C\|f_x\|\). Splitting \(g\) along \(u_E\) and its orthogonal complement gives \(\mathbb E[g_T\operatorname{sign}(g\cdot u_E)]=\sqrt{2/\pi}\,u_E(T)\). Bessel's inequality for the orthonormal scalar functions \(g_T\) gives \(\sum_T\|\mathbb E[g_T S]\|^2\le\mathbb E\|S\|^2\), yielding the factor \(\pi/2\). Now sum over \(x\). Minimizing \(\log M^2\) gives \(p=1-\rho/\epsilon\), using the limit as \(p\uparrow1\) for \(R=0\).

CHECKED in [Thinning.lean](../work/2026-12-23/b14/Thinning.lean) by the Lean 4.33.1 kernel. When \(\epsilon=1/2,\ p=1/3,\ h\ge3R\), the site weights for absent and present are \((3/2,0)\) for exceptions, \((3/4,3/2)\) for other chosen good sites and \((1,1)\) elsewhere. The theorems unbiased and three_per_exception check the product mean one and weighted second moment at most \((27/32)^R\) on every finite list. The denominators per site are 12 and 96 respectively. This check covers the weights only.

## Limits

Pairwise orthogonality before projection alone does not suffice. For orthonormal \(u,v\), projection onto \(u\) merges the orthogonal pair \((u\pm v)/\sqrt2\). I did not check the preceding arithmetic construction of all the source spaces. CHECKED by logarithmic differentiation, for \(0<\epsilon<1\) and \(R>0\) the first bound gives a gain before \(C^2\) exactly when \(h\epsilon>2R\). The refinement needs \(h\epsilon>R\). All prefactors still count.

CHECKED independently by a matching example. Take one sector, \(h\) two-dimensional sites, \(W=\mathrm{span}(e_0)\), and \(P\) the projection onto \(v=\sqrt{1-\epsilon}\,e_0+\sqrt\epsilon\,e_1\). Normalize the truncation of \(v^{\otimes h}\) to basis tensors having at most \(R\) ones. Group by the set of ones, so \(C=1\). The squared output is exactly \(\Pr(\mathrm{Bin}(h,\epsilon)\le R)\). For \(\rho<\epsilon\) the single term at \(R\) is at least \(e^{-hD(\rho\|\epsilon)}/(h+1)\), since it is a mode under parameter \(\rho\) and the probability ratio there is the exponential. Thus the exponential rate cannot improve in general. For fixed \(\rho>\epsilon\) the probability tends to one. At \(h=2R,\epsilon=1/2\) it is at least one half.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open for paired transfer slabs. Project midpoint links to Haar constants after antisymmetrizing the two outputs. First test 3 after one contraction. Then charge the squared norm of the unaveraged tensor against the exponential gain. CHECKED in the [slab test](../coverage/2026-12-23.md) that a split by midpoint representation labels fails on the constant sector. Independent rank-one factors can use up every apparent gain. A usable decomposition needs an additional nonabelian estimate uniform in the cutoff.
- Deng–Chen separation conjecture in higher dimensions (2026-12-28) · ARGUED. In the setting of §1, try one rational nonintegral expanding direction and two integral directions. Group the frequencies by the first coordinate. Test whether the row sums on each selected site can be nonzero for every pair of groups as in (5.10). A pair whose row sums all vanish blocks the rank-one verification of 3. Untested.
