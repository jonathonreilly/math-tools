---
name: Amplifying an average cell-degree saving
does: Converts a strict Gaussian retained-variance advantage over mean cost into Boolean functions with arbitrarily large first-level sum relative to square-root degree.
use_when: Cells have unequal algebraic costs, cheap reports carry information, and independently repeated reports may be merged.
kind: construction
field: Boolean Fourier analysis and probability
status: proved
checked: Codex by hand, complement degree, rare-word loss, lower semicontinuity and sign readout
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Unbounded-Violations-of-the-Square-Root-Degree-Bound-September-26-2026/Unbounded-Violations-of-the-Square-Root-Degree-Bound-September-26-2026.pdf §2 and §5, refinement lemma and mean-cost amplification theorem
found: 2026-12-22
---

## Statement

**PROVED.** Let \(q\ge2\) be integral, \(\mathcal P:\mathbb R^q\to\mathcal L\) a finite measurable partition with Gaussian-null cell boundaries, and \(\ell(l)\in\{1,\ldots,q\}\) integer costs. On every product of finite alphabets require each cell indicator to be a linear combination of functions of at most \(\ell(l)\) coordinates, pointwise. For \(q\) independent standard normals \(G_i\) let
\[
 V=\operatorname{Var}\mathbb E[\sum_iG_i\mid\mathcal P(G)],\qquad
 c=\mathbb E\ell(\mathcal P(G)).
\]
If \(V>c\), then for any \(C>0\) there is a nonconstant sign-valued function \(f\) on some finite uniform sign cube with \(\sum_i\mathbb E[f(X)X_i]>C\sqrt{\deg f}\), using real multilinear degree.

**PROVED (sufficient input).** One positive-probability continuity event \(A\) of cost \(q-1\) with \(\operatorname{Var}(\sum G_i\mid A)<1\) suffices. Give it one label. On its complement use a finite rectangular grid of cost \(q\) fine and broad enough that a midpoint predictor, zero per tail coordinate, has total integrated squared error there below \(\Pr(A)(1-\operatorname{Var}(\sum G_i\mid A))\). Then the overall residual is below \(\Pr(A)\), while \(c=q-\Pr(A)\). See the [selected failure construction](selected-failure-report.md).

## Why it works

**CHECKED.** For a finite observation \(F\) of a sign cube let \(H\) be the bit sum, \(T=\mathbb E[H\mid F]\), \(v=\mathbb E T^2>0\), and \(D\) bound every cell's degree. Every function of \(F\) has the same bound. Apply the partition to \(q\) independent standardized scores \(Z=T/\sqrt v\). The new label \(L\) has cell degree at most \(D\ell(L)\) by expansion on disjoint blocks, and its score variance is \(vV_Z\), using \(Z\) instead of \(G_1\).

Fix \(0<2\delta<V-c\). Start with the exact sum of many signs, \(v=D\). Maintain \(V_Z>V-\delta,\ c_Z<c+\delta/2,\ \mathbb E|Z|>1/2\). These hold near the normal law along centred variance-one sequences. Cell probabilities converge and restricted first moments converge by truncation with error at most \(q/t\) at level \(t\). The retained variance is a sum of squared restricted first moments divided by cell probabilities. Keeping just positive-limit cells gives the lower limit bound.

**PROVED.** In \(K\) independent copies retain each word costing at most \(K(c+\delta)\) and merge **all** other words. The merged indicator is one minus the sum of retained indicators, so every word now costs at most \(DK(c+\delta)\), including on exceptional inputs. **CHECKED.** If \(U\) sums the \(K\) label scores and \(p_K\) is failure probability, the lost variance is at most \(\sqrt{p_K\mathbb E U^4}=o(KvV_Z)\). Indeed for fixed current finite score of variance \(\tau^2=vV_Z\) the fourth moment is \(K\mathbb E T_L^4+3K(K-1)\tau^4\), and \(p_K\to0\). The normalized new score has the same normal limit as \(U/(\tau\sqrt K)\), restoring the invariant. Each round can thus multiply \(v/D\) by any fixed \(1<\lambda<(V-\delta)/(c+\delta)\). Stop above \(4C^2\). The sign of \(T\), with ties positive, has degree \(\le D\) and signed sum \(\mathbb E|T|>\sqrt v/2\).

## Limits

**CITED.** The central limit theorem and law of large numbers apply afresh to each fixed finite stage. Batch sizes can depend on that stage. No useful dimension bound is supplied. A small failure probability alone need not control an unbounded score's squared tail. I did not verify a uniform rate or formalize the probabilistic limits.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, exploratory).** Combine expensive boundary descriptions into one residual event for independent replicas. Test whether its transfer-weighted second moment is small uniformly in the cutoff. Rank of a sum of projectors can grow with the number retained, whereas polynomial degree takes their maximum. This blocks a direct rank argument.
- **ARGUED • Fourier entropy–influence conjecture (2026-12-22, open).** A batching approach would need estimates for entropy lost by merging and influence of the merged indicator. Neither has the maximum-degree closure used here.
