---
name: Extract formal identities from contracting samples
does: Transfer a smooth identity on a sparse graph to each weight of its polynomial closure.
use_when: Transport of a monomial block has a known exponent and inverse conditioning is controlled on return times.
kind: algebraic
field: Hyperbolic dynamics
status: proved
checked: CHECKED by Codex by comparing the truncation error to the inverse weight and by a smooth flat-function test. The normal-form construction and regularity of the entire tower were not checked.
source: [Fiber analyticity and finite blocks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/02-normal-forms.tex#L517-L593) · [Homogeneous parameters, evaluation and opposite pairing](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/03-hulls.tex#L253-L406)
found: 2026-12-22
---

## Statement

PROVED · Here is the finite-level implication. Give finitely many coordinates strictly positive real weights. For each sufficiently large ordinary Taylor cutoff $b$ include all monomials through degree $b$, completing every weight block met. Let $M$ be their evaluation vector and $E$ the span of $M(x)$ on the actual germ $S$ at zero. Require a direct splitting by weights $E=\bigoplus E_d$. Suppose that for each pure vector $u\in E_d$ and each $\epsilon>0$ there are arbitrarily large $n$ with
$$
u=\sum_i c_iM(x_i),\quad x_i\in S,\quad |x_i|\le C e^{-\gamma n},\quad
\sum_i|c_i|\le C_\epsilon e^{(d+\epsilon)n}.
$$
Here $\gamma>0$ is independent of cutoff, and the spans project onto the smaller spans weight by weight. If a smooth function vanishes on $S$, each weighted homogeneous Taylor part vanishes on the common zero set of the polynomial identities on $S$.

## Why it works

Fix $d$ first. Take $b$ so all weight $d$ monomials are present through degree $b$ and $\gamma(b+1)>d+\epsilon$. Apply the representation to the Taylor polynomial, padding missing coefficients by zero. All other weights disappear exactly. The remainder costs $O(e^{(d+\epsilon-\gamma(b+1))n})$. Hence the weight part annihilates $E_d$ and by splitting all of $E$. It is itself a polynomial identity. In the paper the representation comes from pulling a pure vector back on its invariant block and expanding in a uniformly conditioned evaluation basis at recurrent source points. Its cost uses the **selected weight**, even when the array is much larger.

For two independent families use products of the evaluation arrays and comparable return lengths. A joint remainder $O((|x|+|y|)^{b+1})$ must beat both costs multiplied. In the plaque application this preserves the constant wedge of opposite conormals. A bilinear pairing constant on two sets stays constant on their affine spans.

## Limits

A formal zero need not be a zero function. If the germ is a smooth manifold fibered over a base, the argument can be recentered at points of the graph above dense base labels, and the restricted functions are analytic on connected fibers, then flatness on each such fiber gives vanishing there, followed by continuity in the base. Smoothness alone fails for the extension of $e^{-1/t^2}$ by zero at $t=0$. In the source the hidden polynomial degrees are bounded uniformly in the iterate. Finite interpolation passes this property to the limit and analytic inversion is only in hidden coordinates.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED · A possible use is extraction of identities for operators of fixed scaling dimension. Test the inverse conditioning after adding higher operators. If the inverse growth follows the largest truncation weight, this argument cannot discard the remainder. No such stable array established.
- ARGUED · For smooth rigidity of more general Anosov systems, first test whether both transport directions give compatible weights for mixed identities.
