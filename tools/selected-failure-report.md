---
name: Low-degree reporting by subtracting the all-pass event
does: Produces a report on m plus one independent scores with cell cost m and retained variance strictly above m in the Gaussian model.
use_when: One wants to keep more information about a sum than is possible by revealing a fixed subset of the coordinates.
kind: construction
field: Boolean Fourier analysis
status: proved
checked: Codex checked Gaussian scaling by hand, report identities and a finite example in Lean 4.33.1, with axiom-free numerical checks
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Unbounded-Violations-of-the-Square-Root-Degree-Bound-September-26-2026/Unbounded-Violations-of-the-Square-Root-Degree-Bound-September-26-2026.pdf §§2–4, reporting rule and variants, Appendices A–B
found: 2026-12-22
---

## Statement

**PROVED.** For \(m\ge3\), take independent centred variance-one real inputs \(u,z_1,\ldots,z_m\), intervals \(I_i\), and a selector \(i=i(u)\in\{1,\ldots,m\}\) with finitely many cuts and fixed tie conventions. Let \(B\) mean all leaves \(z_j\in I_j\), \(P\) mean all except possibly \(i\) pass, \(A=P\setminus B\), \(L=u+\sum z_j\). Report only the event tag on \(A\), all leaves on \(B\), and \(u,i\) and the unselected leaves on \(P^c\), with disjoint tags. On every finite product alphabet each report indicator is a linear combination of functions of at most \(m\) coordinates. For every real \(b\),
\[
 \operatorname{Var}\mathbb E[L\mid\text{report}]\ \ge\
 m+\mathbb E[\mathbf1_A(1-(L-b)^2)].
\]
For independent standard normals, the gain on the right can exceed \(3\Pr(B)/4>0\) for a fixed finite choice. This also holds for the retained-variance gain if the all-pass report is merged into one tag.

## Why it works

**PROVED.** With \(\chi_j=\mathbf1_{I_j}(z_j)\),
\[
 \mathbf1_A=\sum_i\mathbf1_{\{i(u)=i\}}\prod_{j\ne i}\chi_j-\prod_j\chi_j.
\]
Every ordinary report omits a variable independent of the reported data and event. Predict by the reported sum there and by \(b\) on \(A\). The mean squared error is one minus the displayed gain.

**CHECKED.** For odd \(m\) large put \(R=\sqrt{8\log m}\), \(h=m^{-3/2}\). Take centres equally spaced from \(1-R\) to \(1+R\), half-width \(h\), nearest centre to \(1+u\) for \(|u|\le R\) (lower index on ties), middle otherwise. Write \(\beta_j,\mu_j,s_j^2\) for interval probability, mean and variance. Set \(S=\sum s_j^2,\ b=\sum\mu_j-1\). Subtract the all-pass term from the \(P\) term. The gain becomes
\[
 \Pr(B)(1+S-J),\qquad
 J=\mathbb E_u\frac{(1+u-\mu_i)^2+S-s_i^2}{\beta_i}.
\]
The \(+1\) comes from the squared shift on \(B\). On the central range the density divided by \(\beta_i\) is \(O(e^{2R}/h)\), the numerator is \(O((R^2+1)/m^2)\), giving \(o(1)\) after integration. The fallback costs \(O((R+1)m^{-5/2})\). Merging \(B\) and predicting \(\sum\mu_j\) there costs exactly \(\Pr(B)S\). Appendix A instead conditions on bins and reweights each bin probability by \((1-\beta_i)/\beta_i\).

**PROVED (switching variant).** Add an independent centred variance-one score \(w\). Report the original tuple off \(A\) and just \(w\) on \(A\), with tags. For \(\Pr(A)>0\) this costs \(m+1\) and retains \(m+1+\Pr(A)(1-\operatorname{Var}(L\mid A))\) of the variance of \(L+w\).

## Limits

**CHECKED • Separate finite example.** Use six independent sums of five fair signs, each of variance **five**. For the five leaves use singleton targets \((-3,-1,1,3,5)\). Choose target \(a=u+2\) except \(u=5\) chooses \(3\). Predict \(3\) on \(A\). The gain above 25 is at least \(64000/2^{30}\). Indeed \(\Pr(B)=2500/32^5\), and the analogue of \(J\) is \(4^2/5\) from the one fallback. Thus the gain is \(\Pr(B)(4-16/5)\). [ScoreCheck.lean](../work/openai/b01/ScoreCheck.lean) sums \(5-(u+z_i-a+2)^2\) over the central and selected scores with exact multiplicities on \(A\). Its kernel log covers the counts and weighted sum.

**CHECKED • Direct loss calculation.** [PredictionCheck.lean](../work/openai/b01/PredictionCheck.lean) checks the three cell formulas, the pointwise squared loss and a separate grouped total over **all** outcomes, with axioms listed. At fixed \(u,z_i\), exactly the product of the four other target multiplicities among \(32^4\) assignments passes their four tests. The remaining assignments have error \(z_i\). The total squared loss is \(5\cdot32^6-64000\). By hand, conditional expectation minimizes squared error and the total variance is 30. Each ordinary indicator reads the centre and four leaves, each pass indicator reads just the leaves, and the failure indicator is the displayed signed sum. Each summand therefore uses at most 25 signs and has multilinear degree at most 25. The kernel checks stop short of the product-measure interpretation and the polynomial degree argument. This one finite improvement does not certify iteration.

**ARGUED.** Gaussian event probabilities can be extremely small. Coordinate cost counts variables per summand, not queries. None of the asymptotic normal approximations was formalized here.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, partial transfer).** Wilson test §1 uses a projector-valued score. An orbit predictor with error probability \(\epsilon\) loses at most \(2\epsilon\) of its variance. Section 4 gives such a predictor for hidden reflection choices. Exact subtraction could also separate a single bad block from the all-good contribution. First check the omitted block's conditional variance. Shared links invalidate the independent unit-cost calculation unless conditioned away. The Boolean degree saving has no demonstrated analogue here, and the variance retained by the report is still unbounded by the desired small constant.
- **ARGUED • Fourier entropy–influence conjecture (2026-12-22, exploratory).** Try this as an adversarial family. First compute both entropy and total influence under the switch. A large signed first level alone says little about their ratio.
