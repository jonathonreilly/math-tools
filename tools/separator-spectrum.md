---
name: Spectral errors from two conditional separators
does: Control every centered singular value by a smaller table without a minimum cell mass.
use_when: One can coarsen two correlated observations and test the information discarded at each end.
kind: comparison
field: Probability and operator theory
status: proved
checked: Codex checked the operator bounds by hand and derived the summed-square version for endpoint coarsenings.
source: https://doi.org/10.5281/zenodo.25646488 §§21–25, pp. 25–28, Lemmas 21.1 and 22.1
found: 2026-12-26
---

## Statement

PROVED. On standard Borel spaces write \(T(X,Y)g=E[g(Y)\mid X]\) on mean-zero \(L^2\), and \(s_j\) for its approximation numbers, starting at 1. On a table these are singular values of \((p_{xy}-p_xp_y)/\sqrt{p_xp_y}\), deleting null rows and columns. For jointly observed \(A,Y,Z,C\), require the conditional joint-to-product log density ratios for \((A,C)\mid Y\) and \((Y,C)\mid Z\) to have absolute value at most \(\epsilon\le1\) almost surely, with mutual absolute continuity. Then
\[
 \|T(A,C)-T(A,Y)T(Y,Z)T(Z,C)\|\le4\epsilon,\quad
 s_j(A,C)\le s_j(Y,Z)+4\epsilon.
\]
If the channels from \(A,C\) to \(Y,Z\) act independently given their respective endpoints, the reverse inequality holds without error. Changing the table law by an absolute log likelihood ratio at most \(b\le1\) costs at most \(10b\) per index.

## Why it works

CHECKED. Conditional covariance of unit tests is bounded after averaging by \(e^\epsilon-1\) via conditional Jensen and Cauchy. Replace the first test by its conditional mean given \(Y\), then condition the new pair on \(Z\). The end factors are contractions. For the law change, transport functions by square roots of marginal likelihood ratios. The joint multiplier differs from 1 by at most \(e^{2b}-1\), and moving the constant vectors costs \(2(e^{b/2}-1)\). Convexity on \([0,1]\) gives the stated constant.

CHECKED extension for deterministic \(Y=Y(A), Z=Z(C)\). Write \(p=dP_{AC}/d(P_A P_C)\in L^2\), and let \(P,R\) be projections averaging over the fibers of \(Y,Z\) in the **product** measure. Then
\[
 \sum_j s_j(A,C)^2=\sum_j s_j(Y,Z)^2+
 \|(I-P)p\|_2^2+\|(I-R)Pp\|_2^2.
\]
Indeed the centered kernels are \(p-1\) and \(RPp-1\). The other two summands are orthogonal martingale differences. This version needs no log hypothesis.

## Limits

A common error per index cannot be summed over growing ranks. The extension pays for the tails in \(L^2\) explicitly. The paper's passage across meshes assumes summable comparison errors and fixed-index limits. No such rates checked here.

## Tried on

- Yang–Mills (2026-12-26) CHECKED reduction, open estimates. At even period \(D\), for a symmetric nonnegative transfer kernel let \(U=T^{D/2}\). Opposite endpoints have joint density \(U^2/\operatorname{Tr}T^D\) with the square pointwise. In marginal coordinates the amplitude \(\sqrt p\) has fourth Schatten power \(\operatorname{Tr}T^{2D}/(\operatorname{Tr}T^D)^2\), by unitary change of measure on the support. Put \(S=\sum s_j^2\). Testing constants bounds this power below by \((1-S/2)_+^4\) since \(2-2E_{\rm prod}\sqrt p\le S\). Thus \(S\le1/4000\) at each of four successive axis doublings suffices by log weights \(8,4,2,1\) and \(-\log(1-x)\le x/(1-x)\). Try gauge-invariant coarse slice labels. One centered correlation above \(1/\sqrt{4000}\) in magnitude kills this budget. Check both residuals for cutoff growth and require a Wilson-specific improvement over U(1).
