---
name: Reducing the negative moment by a covariance path
does: Preserve exact zero marginals while making the projected second moment of the negative part arbitrarily small.
use_when: A signed stencil has the correct quadratic response on visible directions but may be indefinite elsewhere.
kind: construction
field: Euclidean Ramsey theory
status: proved
checked: Codex checked the Schur complement, Gaussian differentiation, convolution and normalization by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/paper.pdf (§4, Gaussian smoothing and rational weights) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-classification-of-finite-Euclidean-Ramsey-configurations-September-23-2026/build/sections/04-pairs.tex#L42-L257
found: 2026-12-28
---

## Statement

PROVED. Let a finitely supported rational signed weight \(\nu\) on \(\mathbb Z^k\) have zero total and first moments, second moment \(C=\sum \nu(x)xx^\top\), and zero pushforward to each of finitely many subgroup quotients. Suppose \(U\) is real \(d\times k,\ d\ge1\), and \(UCU^\top=I_d\). For any \(\eta>0\) there exist \(n\ge1\) integral, rational \(\zeta>0\), and a finite rational signed weight \(\mu\) with the same vanishing pushforwards and lower moments such that
\[
 \sum_x\mu(x)(x/n)(x/n)^\top=\zeta C,\qquad
 \sum_x\max(-\mu(x),0)\|Ux/n\|^2<\eta\zeta.
\]

## Why it works

On \(H=\operatorname{im}U^\top\), \(C\) is positive definite. Choose \(S=\epsilon P_H+L P_{\ker U}\), first making \(\operatorname{tr}(USU^\top)<\eta/8\), then making \(S+C>0\) by the Schur complement. Average the Gaussian densities \(\phi_{S+tC}\) over \(0\le t\le1\) to obtain \(b\). For \(D_C=\frac12\sum C_{ij}\partial_i\partial_j\), covariance differentiation gives \(D_C b=\phi_{S+C}-\phi_S\). The negative part is bounded by \(\phi_S\). Smoothly cut off at large radius, retaining the strict weighted inequality by Gaussian decay.

Convolve \(\nu\) with \(d_n(x)=n^{2-k}b(x/n)\). CHECKED. The zero lower moments make the scaled second moment exactly \(n^{-2}(\sum d_n)C\). Taylor expansion gives \(n^k(\nu*d_n)(x)=D_Cb(x/n)+O(n^{-1})\) uniformly on fixed rescaled support. Riemann sums transfer the strict inequality. Rationalize the finitely many coefficients of \(d_n\) **before** convolution. Every marginal remains exactly zero.

## Limits

Small projected negative energy gives no control of negative mass, support radius or null directions. In the paper, affine-function lists from the two signs have identical evaluation multisets. After normalization their gradient Gram matrices differ by \(I\). Append common rows of Gram \(\eta I-B_-\) to make the squared-scale ratio exactly \(\eta/(1+\eta)\), where \(\operatorname{tr}B_-<\eta\). The later group correction is a separate argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. For a signed local deformation preserving specified torus marginals, inspect the kernel cost first. Reject if large variance there leaves the small-field region or if the observable requires total variation. A quadratic estimate alone also survives the abelian comparison.
- Euclidean Ramsey theory (2026-12-28) — PROVED use for two exact copies with labelwise permutations. For quantitative dimension bounds, first estimate the integer multiplicities after rationalization.
