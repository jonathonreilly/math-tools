---
name: Split weighted neighbourhoods by reverse walk probabilities
does: Shrink a neighbourhood bound from exp(x) to exp(√x) while retaining almost all weighted triangles and using every original edge at most once.
use_when: You control the edge mass between small sets and need a triangle estimate independent of the largest initial neighbourhood.
kind: multiscale
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex on the size bias, entropy telescope, reverse threshold and summable losses.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Logarithmic-Independence-Bound-for-Clique-Free-Graphs-September-25-2026/paper.pdf §§3–5, weighted triangles, walk entropy and splitting | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Correspondence-Coloring-Graphs-with-a-Forbidden-Clique-October-5-2026/correspondence-coloring-forbidden-clique.pdf §3, local version
found: 2026-12-26
---

## Statement

**PROVED.** In a finite simple graph with positive vertex weights write \(w(S)=\sum_{i\in S}w_i\). Let \(M,T\) be the sums of products of vertex weights over unordered edges and triangles. Suppose that for every \(x\ge1\) and sets \(S,D\) of mass at most \(e^x\), possibly overlapping,
\[
 e_w(S,D)=\sum_{i\in S} w_i w(N(i)\cap D)
 \le C w(S)(x+\log^+(1/w(S))),\qquad C\ge1
\]
with zero at the empty set. Define \(A=10+42C^2+2C,\ B=2\sqrt{A+1},\ a=6(B+A+1)\). Fix \(X\ge32\) with \(2a\log X/\sqrt X\le1/2\). Then \(T\le 2(1+e^X/3)M\).

More usefully, if \(\max_v w(N(v))\le e^x,\ x>X\), one can replace vertices by copies with their full weights, assigning each retained edge to just one pair of copies. The new graph satisfies the same hypothesis, neighbourhoods weigh at most \(e^{\sqrt x}\), and
\[
 T'\ge(1-a\log x/\sqrt x)T-M/x.
\]

## Why it works

1. Peel edges while their current common neighbourhood has mass \(c_{uv}<1/x\), losing at most \(M/x\) triangles by weight. If edges remain, sample an ordered triangle proportionally to \(w_uw_vw_z\). The directed edge law is proportional to \(w_uw_vc_{uv}\). On \(N(u)\) take \(P(v,z)=1_{vz\in E}w_z/c_{uv}\), \(Q=(I+P)/2,\ K_j=PQ^j\). These are reversible for the conditional law proportional to \(w_vc_{uv}\). Since \(K_j=Q^jP\), every entry is at most \(xw_z\) in column \(z\).
2. For \(R=\lceil x\rceil\) bound the average row entropy \(H_j=E_{u,v}\sum_y K_j(v,y)\log(w_y/K_j(v,y))\) between \(-\log x\) and \(A\log x\) for \(0\le j\le R\). Here is the localization argument. Start \(S_0=N(v)\) and enlarge \(S_i\) by all vertices with neighbour mass in it at least \(\theta=x^{-6}e^{-x}\). Double counting gives \(w(S_R)\le e^x(1+e^x/\theta)^R\le e^{20x^2}\). Escape in a row of \(K_i\) is at most \(ix^{-4}\) since new leakage per column outside \(S_{i+1}\) costs at most \(x^2w_y\theta\).
3. Put \(s_v=w(N(v))\). The cross estimate at \(20x^2\) gives mass at most \(21Cx^{-6}s_v\) to \(D_v=\{u\in N(v): w(N(u)\cap S_R)>x^8\}\). **CHECKED.** This is the wrong sampling law until one uses the estimate again. The probability conditional on \(v\) is \(e_w(D_v,N(v))/\sum_{u\in N(v)} w_u c_{uv}\), with denominator at least \(s_v/x\). Split at \(w(D_v)=e^{-x}\) and use \(s_v\ge1/x\) to get at most \((42C^2+2C)x^{-4}\). On the good event use binary entropy plus \(8\log x+Rx^{-3}\), on the bad event use \(x\). This bounds \(H_R\).
4. Stationarity makes \(H_{j+1}-H_j\) the mean relative entropy of a row of \(K_j\) to the mixture row of \(QK_j\), averaging starts with \(Q\). Thus one common \(j<R\) has increment at most \((A+1)\log x/x\). The holding half compares the start row to that mixture, the moving half compares a neighbour row to it. Pinsker and the triangle inequality give mean total variation at most \(B\sqrt{\log x/x}\) along the ordered triangle.
5. At each \(u\) couple all rows of \(K=K_j\) by the same independent proposals (uniform column, uniform number in \([0,1]\)). Accept on first number below the row entry. A pair disagrees with probability at most \(2\,\mathrm{TV}\) by considering the first proposal accepted by either. Keep the label \(y\) at incidence \(uv\) only if **\(K(y,v)\ge w_v e^{-\sqrt x}\)**. Summing that reverse row caps every label class at \(e^{\sqrt x}\). Reversibility exchanges \(v,y\) in the expectation of \(\log(w_v/K(y,v))\), giving \(H_j\). The variable is bounded below by \(-\log x\), hence the rejection probability is at most \((A+1)\log x/(\sqrt x+\log x)\).
6. Keep edges admissible at both ends. At each vertex split by label. Union bound the three disagreements and six possible rejections per triangle, then choose a realization at least as good as its mean. Projecting the two test sets down decreases their mass, and no directed edge is duplicated. Monotonicity of the cross bound in its first mass preserves the hypothesis.

**CHECKED.** Iterate \(x\mapsto\sqrt x\). For \(f(x)=\log x/\sqrt x\), \(f(x^2)/f(x)=2/\sqrt x\), so total multiplicative losses are at most \(2af(X)\) and \(\sum 1/x_i\le1\) over active scales. At exit \(T_{\rm end}\ge T/2-M\) and \(3T_{\rm end}\le e^XM\).

## Limits

An average agreement estimate alone gives no deterministic class cap. Reversibility is used for the reverse threshold, edge injectivity for iteration. Constants are large. I did not optimize them or formalize the coupling.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** A walk confined to either of two disjoint sectors can have perfect agreement inside each sector and retain a second top eigenvalue. Test a block diagonal transfer matrix first. Splitting preserves local triangles but gives no merging across sectors.
- **ARGUED — off-diagonal Ramsey numbers.** Pair with [sparse multipliers](sparse-multipliers.md) for the clique-free independence bound. For sharper dependence on the forbidden clique size, the terminal factor \(e^X\) is the first obstruction.
