---
name: Projection moments from successive affine heights
does: Turn ball growth into a density moment averaged over labels or evaluated on a prescribed affine graph.
use_when: Exact data live on fibers and a density version matters at the evaluation point.
kind: bound
field: Geometric probability
status: proved
checked: CHECKED by hand here, including Jacobian power, scale and null-set quantifiers. Regression constants not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projection-moments-positive-cap-domination-and-Riesz-estimates-on-the-sphere-September-27-2026/paper.pdf §3 integrated orthonormal-projection moment and §5 projection density at deterministic offsets
found: 2026-12-22
---

## Statement

PROVED · Write \(B(z,R)\) for a closed Euclidean ball. \(C\) denotes an absolute constant, possibly different at each occurrence. There are two distinct estimates.

1. Let \(1\le k,\ 2\le q\) be integers, \(k+q\le d,\ k+q-1\le\beta\le d\). A finite positive Borel measure \(\nu\) in \(B(z,R)\subset\mathbb R^d\), \(R>0\), satisfies \(\nu(B(x,t))\le Kt^\beta\) for every \(x\in\mathbb R^d,\ t>0\). Assume its projections by Haar orthonormal row frames \(P\) of size \(k\times d\) are absolutely continuous almost surely. There is a joint density version \(g_P\) with respect to label Lebesgue measure satisfying
\[
 (\mathbb E_P\!\int g_P^q)^{1/q}\le C^d(C\sqrt d)^{k(1-1/q)}K R^{\beta-k(1-1/q)} .
\]
2. Let \(d\ge16,\ k=q=\lfloor d/8\rfloor,\ \alpha=d/2\), \(\sigma\) uniform probability on the unit sphere, \(0\le h\le1\) measurable and \(H\subset B(z,R)\cap S^{d-1}\) measurable. Fix these data before drawing an iid standard Gaussian \(k\times d\) matrix \(X\). Put \(V=\sup_c\int |s-c|^{-\alpha}h(s)d\sigma(s)\), with ambient centers. One Borel version \(g_X\) of the Lebesgue density of \(X_\#(h1_H\sigma)\) for every full-rank \(X\) satisfies, for each deterministic \(b\in\mathbb R^k\),
\[
  (\mathbb E_X g_X(Xz+b)^q)^{1/q}\le C^d V R^{\alpha-k}.
\]

## Why it works

PROVED · Average the projected measure on balls of radius \(\delta\) and expand the power. Integrating out the label leaves \(q-1\) differences from the first sample. At a fixed offset there are \(q\) differences from the prescribed center. A frame on \(m=q-1\) orthonormal columns has density bounded by \((C\sqrt d)^{km}\) because the residual determinant exponent is \((d-k-m-1)/2\ge0\). Gaussian rows give the usual normal density bound for \(m=q\). Triangularize the differences. Each row costs one inverse product of heights above the preceding span. Integrate heights in reverse order. Use the liminf over \(\delta=1/n\) as the density everywhere, differentiate for almost every label, then apply Fatou directly on each graph in case 2.

CHECKED · An \(\ell\)-plane needs at most \((3R/t)^\ell\) balls at scale \(t\le R\) on the relevant disk. Enlarging radii to \(2t\) gives a tube bound \(C^d K R^\ell t^{\beta-\ell}\). The inverse \(k\)-power sum has ratio \(2^{-(\beta-\ell-k)}\le1/2\) in case 1. In case 2 replace \(K,\beta\) by \(V,\alpha\), with \(\ell\le q-1\). The first uncharged point in case 1 contributes \(KR^\beta\), explaining the difference of \(k/q\) in the radius powers.

## Limits

Separate moments at each \(b\) do not bound the supremum inside the expectation. Changing an arbitrary density on the graph can destroy the second conclusion. The exact radius gain can coexist with exponential cost in \(d\).

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use. Fixed Wilson boundary restrictions are neither Haar frames nor independent Gaussian observations. A proposed substitute must control the near-dependent tuples after gauge reduction. A family concentrated on one flat orbit would defeat an ambient tube estimate. Untested.
