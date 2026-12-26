---
name: Sharp sum of cross-intersections
does: Bound all cross-intersections knowing only that each designated pair is disjoint.
use_when: A family of maps separates matched inputs and off-diagonal rank is expensive.
kind: bound
field: Extremal linear algebra
status: proved
checked: CHECKED by Codex by a separate kernel computation for projected evaluations, parity and equality cases.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-crossing-number-of-complete-bipartite-graphs-September-23-2026/paper.pdf §2, subspace lemma and rank corollary, §5 application
found: 2026-12-26
---

## Statement

**PROVED.** In a real space \(W\) of dimension \(N\), take \(m\ge1\) pairs of subspaces with \(U_i\cap V_i=0\). Then
\[
 \sum_{i,j}\dim(U_i\cap V_j)\le \lfloor m^2/4\rfloor N.
\]
In particular, for real \(d\times d\) matrices with every \(X_i-Y_i\) invertible,
\[
 \sum_{i\ne j}\operatorname{rank}(X_i-Y_j)\ge
 2d\lfloor m/2\rfloor\lfloor(m-1)/2\rfloor .
\]
Use graph subspaces in dimension \(2d\), whose intersections have dimension \(d-\operatorname{rank}(X_i-Y_j)\), and subtract \(md\) for the diagonal.

## Why it works

Choose distinct real \(t_i\). Let \(P_h(Z)\) consist of degree \(\le h\) polynomials with coefficients in \(Z\le W\) and values in \(U_i\) at \(t_i\). Put \(P_{-1}=0\), \(k_h(Z)=\dim P_h(Z)-\dim P_{h-1}(Z)\), \(k_{-1}=0\). At a fresh point the evaluation rank is \(k_h(Z)\) by division by the linear factor there. Interpolating at the \(m\) nodes gives \(\sum_{h<m}k_h(Z)=\sum_i\dim(U_i\cap Z)\), starting at zero.

At that fresh point extend a basis of evaluated columns at each degree \(e\), adding \(\ell_e=k_e(W)-k_{e-1}(W)\). A nonzero full column minor through degree \(h\) costs degree at most \(\sum_{e\le h}e\ell_e\). At node \(j\) it loses at least \(k_h(V_j)\) ranks. Indeed modulo \(V_j\) the generic rank is at most \(k_h(W)-k_h(V_j)\), larger minors vanish identically, and projection at the node is injective on \(U_j\). Change the columns by a constant invertible matrix to exhibit that many vanishing columns. Each contributes a linear factor. Summing multiplicities, then summing over \(0\le h<m\), charges each \(\ell_e\) exactly \(e(m-e)\) in the upper bound. Maximize this and use \(\sum\ell_e\le N\).

**CHECKED.** Equivalently the kernel of evaluation modulo \(V_j\) at a fresh \(t\) contains \(P_h(V_j)+(\xi-t)P_{h-1}(W)\). The overlap is exactly \((\xi-t)P_{h-1}(V_j)\) by division in \(W/V_j\). This gives the claimed loss even when evaluation into the quotient has additional kernel. Splitting indices as evenly as possible between \((W,0)\) and \((0,W)\) attains the bound. The rank coefficient is \(2r(r-1)\) for \(m=2r\) and \(2r^2\) for \(2r+1\).

## Limits

Exact dimensions only. Scaling matrices down destroys any absolute norm consequence. No independent check of the companion drawing normalization.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), failed as a trace bound.** One could compare boundary maps at matched and unmatched twists. But replacing all differences by \(\epsilon\) times themselves preserves ranks and shrinks their squared norms arbitrarily. No control of thermal weights follows.
