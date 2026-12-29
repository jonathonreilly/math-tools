---
name: Walsh restriction with an absolute Gram bound
does: Bound an oscillatory second moment of a large sum of phases from pairwise Gram entries and small local tangents.
use_when: Pair correlations are available but computing every twisted pair moment is expensive.
kind: bound
field: Probability and Fourier analysis
status: proved
checked: CHECKED by Codex — the Gram division and four local membership choices by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf Appendix A, From the finite products to the anisotropy bound
found: 2026-12-27
---

## Statement

PROVED in the appendix for its predictor. CHECKED finite form. Let $(e_j)_{j\in J}$ be independent fair signs independent of all external variables. Write $U_v=U_v^0\exp(i\sum_{j\in J}b_{vj}e_j)$ and $Z=Z^0\exp(i\sum_{j\in J}a_je_j)$ with external unit phases and deterministic real angles. Assume $|\tan b_{vj}|\le t<1$, with all tangents defined. For finitely many complex $w_v$ set $G=\sum_v w_vU_v$, $T=\sum_{v,w}|w_v w_w|\,|\mathbb E U_v\overline{U_w}|$, $c_j=|\cos a_j|,s_j=|\sin a_j|$. Then
$$|\mathbb E ZG^2|\le T\prod_j\min\left(1,\frac{(1+t^2)c_j+2ts_j}{1-t^2}\right),\qquad
|\mathbb E ZG|\le \sqrt T\prod_j\min\left(1,\frac{c_j+ts_j}{\sqrt{1-t^2}}\right).$$

## Why it works

PROVED. Choose any subset $K\subset J$ and absorb its complement into the external phases. Expand $G=\sum_{A\subset K}i^{|A|} e_A H_A$ where $e_A$ multiplies the selected signs, and each phase coefficient contains all cosines on $K$ times tangents on $A$. Compare its squared norm termwise to the full Gram matrix. Each local Gram entry contributes $\cos b_{vj}\cos b_{wj}(1+\tan b_{vj}\tan b_{wj})$, hence $\|H_A\|_2\le\sqrt T\,t^{|A|}(1-t^2)^{-|K|/2}$.

CHECKED. In the square the two equal-membership choices cost $c_j$ and $t^2c_j$, the unequal choices $ts_j$ each by independence and Cauchy–Schwarz outside. In the linear case there are just two choices. Include precisely the improving coordinates.

## Limits

Replacing $T$ by $\mathbb E|G|^2$ can lose the termwise domination. The bounds can be vacuous near $t=1$. CHECKED. A [separate implementation](../work/degree31.py) reproduced the three finite upper numerators in Appendix A, giving bounds $.011,.015,.0032$ with the source's rounding allowances. The [log](../work/degree31.log) records the exact integers. I did not run any supplied code or fully audit the passage to infinite products.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Open for conditionally independent variables. Try a set of links no two sharing a plaquette, retain external phases, and inspect the ratio between the twisted and untwisted local Gram entries. A vanishing denominator or product tending to one kills that version. The actual biased one-link law needs a different local estimate.
