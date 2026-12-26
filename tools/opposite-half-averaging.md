---
name: Opposite-half averaging of dependent products
does: Averages the unused half of a path over continuations to preserve a small discrepancy factor under a correlated random weight.
use_when: Cauchy–Schwarz loses the small factor and a cut exposes many independent components after conditioning.
kind: concentration
field: Probability on trees
status: proved
checked: CHECKED by Codex by deriving the cut cost and the exponent of the exceptional probability. Conditional branch inputs use §§2–3.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026/article.pdf §7, continuation below a cut, concentration and weighted paths
found: 2026-12-22
---

## Statement

**PROVED.** Here is the estimate in input form. On a \(d=b+1\) regular tree, \(b\ge2\), take jointly invariant real edge discrepancies \(D_e\), \(|D_e|\le B\), and multiplicative path weights \(P\) with directed factors in \([0,1]\). Require \(E(\sum D_e)^2\le C_{\rm v} n S\) on each deterministic oriented simple path of length \(n\), \(S=E D_e^2\). From a vertex, average \(P^2\) on length-\(\ell\) paths excluding at most one first neighbor. Call this \(G_\ell^+\) for forward traversal and \(G_\ell^-\) for reverse traversal.

Assume for either orientation, \(k=\lfloor\ell/2\rfloor\ge1\), that \(G_\ell^\pm\le A N^{-1}\sum_{y=1}^N Z_y\) where \(N\ge b^k\) is deterministic, \(0\le Z_y\le1\), and conditionally on a common sigma field the \(Z_y\) are independent with means \(\le e^{-c_0\omega(\ell-k)}\), \(c_0>0,\ 0<\omega\le1\). Put
\[
 \eta=\min(c_0/4,\log(b)/8),\qquad
 m=\left\lceil\max(2,4\log(2)/c_0)/\omega\right\rceil .
\]
For a fixed oriented path of length \(r\ge2m\),
\[
 E[P^2(\sum D_e)^2]\le
 2 A C_{\rm v} e^{-\eta\omega r/3} r S
 +2 B^2 r^2\exp[-b^{r/12}/(2b)] .
\]
Two marginal weights added together double the constants. No independence between \(D\) and the weights is needed.

## Why it works

**PROVED, CHECKED.** For \(\ell\ge m\), the conditional means are at most half of \(\tau=e^{-\eta\omega\ell}\). Hoeffding's inequality (CITED) gives failure probability at most \(\exp(-N\tau^2/2)\le\exp[-b^{\ell/4}/(2b)]\). Split the discrepancy sum in halves \(U,V\), paying 2. For \(U^2\), drop the prefix weight and average suffixes by invariance fixing the prefix pointwise. On the good event pay \(A\tau EU^2\), on the exception pay the deterministic bound for \(U^2\) times its probability. For \(V^2\) fix the suffix and average **backwards**. Both lengths are at least \(r/3\).

**PROVED.** For the [critical binary broadcast](branch-information.md), the factors are \(a(Y)\) with message arrow opposite traversal. Drop the first \(k\) factors of each squared product. Forward continuations already depend only on descendants. For reverse ones delete the incoming parent message at depth \(k\). It has magnitude at most \(\beta=\operatorname{atanh}\theta\), and recursion through \(\psi(h)=\operatorname{atanh}(\theta\tanh h)\) contracts by \(\theta\). Since \(|(\log a)'|\le2\), the total multiplicative cost is \(A=\exp(4\beta/(1-\theta))\). Conditional on the actual depth-\(k\) spins, descendant averages are independent. Integrate intact side branches in reverse order for the modified product. This supplies the required conditional mean even at degree three. The [variance estimate](joining-path-variance.md) supplies \(C_{\rm v}\).

## Limits

Small unconditional means alone do not control the exceptional term. Loss of the reverse cut estimate leaves one half uncontrolled. Exponential branching is what makes the error doubly exponential.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for direct path counting.** The number of disjoint terminal regions at radius \(r\) in a four-dimensional lattice is only polynomial in \(r\). Counting paths as independent samples fails before estimation. A block version would need a separate concentration argument for averaged transmissions.
