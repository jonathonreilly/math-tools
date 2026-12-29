---
name: Entropy recovered from a hidden resampling mask
does: Use an entropy-selected pool of fixed coordinates to force a quantitative information bonus in a union.
use_when: Two copies may agree on a random set and the mask itself is absent from the output.
kind: counting
field: Extremal set theory and information theory
status: proved
checked: Codex checked the pool variation, binary information inequality and shared-prefix argument by hand.
source: https://doi.org/10.5281/zenodo.25646748 §4.3–4.5, pp. 18–20, Lemmas 4.3–4.4
found: 2026-12-26
---

## Statement

PROVED, parameterized form. Use nats and let \(h\) be binary entropy. For any random binary word \(X\) and \(0<t\le\log2\), maximize
\[
 E_{A\subseteq B}H(X_A)-t|B|/2
\]
over pools \(B\), with \(A\) a uniform subset independent of \(X\). Given \(A,X_A\), draw \(Y\) independently from the same conditional law. Put \(Z=X\lor Y\). For \(i\notin B\), \(H(X_i\mid X_B)\le t\). For \(i\in B\), set \(v_i=E\operatorname{Var}(X_i\mid A\setminus\{i\},X_{A\setminus\{i\}})\). Then
\[
 H(Z)-H(Z\mid A)\ge\tfrac12\sum_{i\in B} v_i^2
 \ge |B|[q(1-q)]^2/2,\qquad h(q)=t,\quad 0\le q\le1/2 .
\]

## Why it works

CHECKED. The reward change on adjoining a site is half its mean conditional entropy given a random half of the old pool. Deleting any included site thus witnesses mean entropy at least \(t\). Writing \(h(p)\) as a function of \(p(1-p)\) gives an increasing concave function (differentiate and use \(\operatorname{arctanh} x\le x/(1-x^2)\)). Jensen forces \(v_i\ge q(1-q)\). The two output probabilities given the mask bit are \(P(X_i=1)\) and that value plus \(v_i\), by conditional independence off the mask. Since \(h''\le-4\), their midpoint entropy gap is at least \(v_i^2/2\). Independence of mask bits and conditional subadditivity sum these lower bounds.

For \(H(Z\mid A)\) process the fixed set first, the remaining pool second, outsiders last. Both pasts then contain the entire shared prefix when handling any resampled bit. The same one-copy conditional kernels work in the independent and masked experiments.

## Limits

The bonus can vanish for an empty pool. The paper combines two entropy inequalities with this term. Its numerical scalar enclosures and hence the final 0.3835 threshold were not independently certified here.

## Tried on

- Frankl's union-closed sets conjecture (2026-12-26) PROVED use in the paper. For uniform input on a union-closed family the output entropy cannot exceed input entropy. ARGUED next test for improving the constant is a two-point conditional law that defeats the proposed scalar inequality.
- Yang–Mills (2026-12-26) ARGUED. No direct use. Resampling links conditionally preserves a marginal but there is no coordinatewise union preserving the Wilson constraint and entropy ceiling.
