---
name: Reweighting a projection to bound every absolute row sum
does: Turn a uniform weighted quadratic estimate into a maximum row estimate while preserving half of a prescribed test measure.
use_when: A projection changes with the inner product and the bad rows cannot simply be discarded.
kind: bound
field: Electrical networks and metric geometry
status: proved
checked: CHECKED by Codex, fixed point, weighted conjugation, entropy normalization and the heat integral
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §4, weighted projection and Appendix A
found: 2026-12-26
---

## Statement

**PROVED** On a connected loopless graph on \(n\ge2\) vertices with oriented incidence matrix \(B\), give every edge a length \(\delta_e>0\). Let \(V=\operatorname{im}(\operatorname{diag}(1/\delta_e)B)\). For every strictly positive probability \(\lambda\) on the edges there exists a probability \(\sigma\ge\lambda/2\) coordinatewise for which the \(\ell^2(\sigma)\)-orthogonal projection \(P\) onto \(V\) has
\[
 \max_e\sum_f|P_{ef}|\le2\sqrt2\log n .
\]
Both \(P\) and \(I-P\) contract the weighted quadratic norm. The paper uses the complete graph and the convenient bound \(H=4\log(2n)\). The proof works on the stated connected graph.

## Why it works

**CHECKED** More generally suppose a continuous nonnegative array \(R_e(\sigma)\) obeys \(\sum\sigma_eR_e^2\le L^2,\ L>0\) for all probabilities \(\sigma\ge\lambda/2\). Set \(u_e=\sigma_eR_e^2/(2L^2)\). The map \(u+(1-\sum u_e)\lambda\) maps this compact convex set to itself. **CITED** Brouwer gives a fixed point, hence \(u_e\le\sigma_e\) and \(R_e\le\sqrt2 L\) at once. For the graph, \(R\) consists of the absolute row sums. Continuity follows by fixing a basis of \(V\) in the weighted Gram formula. With \(D=\operatorname{diag}\sqrt{\sigma},\ C=\operatorname{diag}(\sigma_e/\delta_e^2)\), \(Q=DPD^{-1}\) projects in Euclidean norm onto \(\operatorname{im}(C^{1/2}B)\), and \(\sum\sigma_e R_e^2=\||Q|\sqrt\sigma\|_2^2\), with entrywise absolute value.

**CITED and rederived in Appendix A** Gurel-Gurevich, Nachmias and Sachdeva give \(\||Q|\|_{2\to2}\le2\log n\). Here is the argument. For positive edge weights \(w\) use vertex masses \(\mu_i=\sum_{e\ni i} w_e^2/(2\|w\|^2)\), \(M=\operatorname{diag}\mu,\ L_G=B^tCB,\ K_t=e^{-tM^{-1}L_G}M^{-1}\). Spectral decomposition gives
\[
 Q=\int_0^\infty C^{1/2}BK_tB^t C^{1/2}\,dt,\quad K_{2s}=K_s M K_s .
\]
For \(h=K_s e_v\) the \(\mu\)-mean is one and \(h\) is positive for \(s>0\). The negative entropy derivative is \(\mathcal I=\sum c_{ij}(h_i-h_j)(\log h_i-\log h_j)\), integrating to \(\log(1/\mu_v)\) from a point mass to equilibrium. By Cauchy and logarithmic mean at most arithmetic mean,
\[
 (w^t C^{1/2}|Bh|)^2\le\mathcal I\sum_{ij}w_{ij}^2(h_i+h_j)/2=\mathcal I\|w\|^2 .
\]
Expand \(K_s M K_s\) by columns, take absolute values, integrate and sum with weights \(2\mu_v\). This gives \(w^t|Q|w\le2\|w\|^2\sum\mu_v\log(1/\mu_v)\). Use symmetry and replace general inputs by their absolute values.

## Limits

**CHECKED** A quadratic bound for a single weighting does not justify the fixed point. The bound needs a family, including weights arbitrarily redistributed within the reserved half. The factor \(\log n\) remains. For an arbitrary subspace the electrical estimate needs a replacement.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. Give a finite set of boundary observables adjustable weights when bounding the costs in [split-purity](split-purity.md). The first test is a uniform mean square estimate for all weights leaving half the reference law. If the best such bound grows like the graph size or its logarithm as the lattice is refined, this cannot supply the desired uniform estimate. A fixed physical list would still need a remainder bound.
- **ARGUED** Oblivious routing (2026-12-26) · Test the same fixed point for a restricted conductance family. If the weight update leaves that family, the result gives no routing guarantee there.
