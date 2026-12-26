---
name: Opening a tensor trace after integration by parts
does: Control a closed tensor network by one cut dimension even when differentiation adds many extra cycles.
use_when: A trace cycle survives and every extra vertex touches two distinct points on it.
kind: bound
field: High-dimensional probability
status: proved
checked: Codex checked the ordering with parallel edges, a two-vertex cycle and a weighted closing map.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §4, tensor divergence bound, opening the trace
found: 2026-12-26
---

## Statement

PROVED contraction step. Take a finite tensor network with real Euclidean edge spaces, scalar full contraction by index matching, and no self-loops. The primary vertices form a specified cycle of nonempty bundles (two vertices with two separate bundles allowed). Extra edges between distinct primaries are allowed. Every secondary vertex has at least two distinct primary neighbors and no secondary neighbor. Write $M_v$ for the largest operator norm over matricizations with both sides nonempty. Cutting one cycle bundle with product dimension $D_B$ gives
$$|\operatorname{contr}|\le D_B\prod_v M_v.$$
CHECKED variant. If instead the cut ends are joined by a matrix $W$ on that bundle, replace $D_B$ by the sum of singular values $\|W\|_1$.

## Why it works

PROVED. Order primaries along the opened path. Insert each secondary between its first and last neighbors. Orient remaining edges forward, with the cut entering first and leaving last. Every vertex now has an input and an output. Carry all unused indices by identities from one matrix multiplication to the next. The resulting map $Q$ has norm bounded by the product, regardless of the width of intermediate spaces. Close once. CHECKED by writing $W$ as a sum of rank-one singular terms and bounding each matrix element of $Q$.

PROVED use. In the $2s$-moment trace of an adjoint divergence under $e^{-H}$, remove one adjoint at a time. A derivative hits a different primary or a Hessian. Commuting through another adjoint contributes $\sum_k(\partial_i\partial_k H)V_k$, introducing a secondary joined to both primaries. The old cycle stays intact. If $D_B=d^b$, $s\ge b\log(d+1)$ absorbs its $2s$-th root into $e^{1/2}$.

## Limits

Integration by parts needs integrability and vanishing boundary terms. The moment trick needs estimates up to the growing derivative orders. It does not convert a fixed first trace to a high moment. Self-loops can contribute an uncontrolled trace. I did not check all derivative constants or the numerical integration scheme.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open after blocking. [A flat-background test](tilted-link-jets.md) fails on one raw layer. Expand the difference between periodic contractions and disconnected copies around the same blocked tensors. Seek one closing operator of bounded trace norm after subtracting common bulk terms. Test the proposed cut on a free translation seam $P$ with no fixed sites. Then $\|I-P\|_1\ge|\operatorname{tr}(I-P)|=D_B$, so permutations alone fail. A useful estimate must include propagation and distinguish nonabelian damping from photon propagation.
