---
name: Minimal correlations and a shared-corner square
does: A minimal failure of conditional independence can be regrouped to increase the number of output-only tests without enlarging its support.
use_when: Three-slot laws are available, longer joint laws are unknown, and extensions can stabilize conditional expectations.
kind: local-to-global
field: Ergodic joinings
status: proved
checked: Codex by hand, extremal regrouping, fibre conditioning and an independent second-moment argument
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-Multiple-Ergodic-Averages-for-Mixing-Transformations-October-4-2026/multiple-ergodic-averages.pdf §§3–6, especially §§5.1–5.3 and 6.1–6.4 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-convergence-of-fourfold-ergodic-averages-for-mixing-transformations-October-4-2026/fourfold-ergodic-averages.pdf §6, axis argument and four-slot square
found: 2026-12-22
---

## Statement

**PROVED (one step of the contradiction, abstracted).** All variables live on standard probability spaces. Consider laws of \(n\) slots with a common parameter array \(P\). Each state has a base variable \(x\) and three groups of outputs \(d_1,d_2,d_3\), possibly empty lists. Allow one list \(L_i\) per slot, either all its outputs (an output role), or \(x\) and any proper subset of the three groups (an input role). Each allowed list has its prescribed product law given \(P\). All copied outputs jointly have product law given \(P\). Assume that lists at any at most three distinct slots also have product law given \(P\).

Over a class of such systems consider nonzero correlations
\[
 \mathbb E\left[\Phi(P)\prod_{i\in J}h_i(L_i)\right],\qquad J\ne\varnothing ,
\]
with bounded real tests, each \(h_i\) centred for its list. Minimize \(k=|J|\), then maximize the number \(r\) of output roles. Choose an input slot \(b\), put \(q=\prod_{i\ne b,\ i\in J}h_i(L_i)\). Assume the following closure for this extremizer.

1. Its entire array can serve as a new state with base \(x_b\), old outputs at \(b\), and one extra list \(L_j\) for each \(j\in J\setminus\{b\}\), assigned whole to groups by any surjection onto three groups. Once the single-state product requirements hold, this system is admitted and has an array law as above.
2. In that new square the row and column through \((b,b)\) each have the old law. Write \(E\) for all new parameters, \(e=E_b\), \(p\) for the column parameters and \(R(e)\) for the row parameters, both known given \(E\). Given the common parameter \(w=p_b=R(e)_b\), \(p,e\) are independent and \(p,R(e)\) have the same distribution.
3. Given \(E\), the distinguished row has its single-state law conditional on \(e\), and its corner state \(y\) has law \(\nu_w\), the old one-slot law over \(w\). The conditional expectation of \(q_{\rm col}\) given \(E\) and this entire row equals \(g(p,y)\), where \(g(P,y_b)=\mathbb E[q\mid P,y_b]\) in the old law.

Then there is a nonzero correlation at the same \(k\) with \(r+1\) output roles. Thus no such extremizer exists if the closure holds throughout.

## Why it works

**CHECKED.** Every smaller selection of lists has conditional product law by expanding tests into means and centred parts. Thus \(k\ge4\), and \(r<k\) by joint independence of copied outputs. In the regrouping the full new output law follows by expansion too. A surviving term of size \(k\) would already have \(r+1\) output roles. When the new base is included, omitting a group drops at least one slot by surjectivity. This proves the two required single-state laws. It explains why the input tests must be allowed to see outputs.

**PROVED.** Let \(u(e,y)=\mathbb E[q_{\rm row}\mid e,y]\). Condition first on \(E\) and the row. Then
\[
 \mathbb E[q_{\rm col}q_{\rm row}\mid E]
 =\langle g(p,\cdot),u(e,\cdot)\rangle_{L^2(\nu_w)} .
\]
The corner law over \(e\) is fixed over \(w\), so \(\mathbb E[u(e,\cdot)\mid R(e)]=g(R(e),\cdot)\) fibrewise. Vanishing would make two independent copies of \(g\) orthogonal almost surely. **CHECKED.** Alternatively on each fibre, for \(V=g(p,\cdot)\), \(C=\mathbb E[V\otimes V]\), the mean squared inner product of two copies is \(\operatorname{tr} C^2\) by expanding in an orthonormal basis. It is positive wherever \(\operatorname{tr}C=\mathbb E\|V\|^2>0\). The initial correlation forces this on a set of positive measure. Use the sign of the displayed conditional expectation as weight. The row product becomes one centred output test at \(b\).

**PROVED.** The papers obtain the conditional identity by repeatedly maximizing squared projection norms for a countable dense family, alternately conditioning on parameters alone and on parameters plus one slot. Vanishing tolerances in an inverse limit force equality of nested projections. Parameter independence uses a deterministic time law on that factor and the change of variable moving the common slot to time zero. The fourfold version also rules out three output roles by iterating arrays along \(N\) axes. Products excluding their common corner are orthogonal given parameters, while each pairs with the corner by the same \(c\). Thus \(N|c|^2\) stays bounded.

## Limits

**CITED.** The dynamical application uses higher-order mixing from outside this batch, relative disjointness and pointwise convergence through three slots. I did not verify all these inputs or the inverse-limit construction. Marginals alone give no shared-corner identity. **CHECKED.** In rank \(d\), \(\operatorname{tr} C^2\ge(\operatorname{tr}C)^2/d\), sharp for an equally weighted orthonormal basis. Qualitative nonvanishing can collapse in growing dimension.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, failed as a uniform bound).** Interpret rows and columns as two replicas conditioned on a common cut. Even with exact conditional factorization, the orthonormal example loses \(1/d\). Test the effective rank of the conditional covariance before attempting any quantitative iteration. A uniform bound would still need a mechanism specific to the gauge theory.
- **ARGUED • General pointwise multiple ergodic convergence (2026-12-22, open).** Try replacing unconditional spatial products by products relative to characteristic factors. Check first that reanchoring preserves the parameter law after selection.
