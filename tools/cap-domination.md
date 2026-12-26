---
name: Positive cap domination by weighted dual tests
does: Replace a selected spherical law by one countable positive mixture with a bound on the cost of small radii.
use_when: A different adversarial test can be chosen after each transition and rare concentrated pieces matter.
kind: comparison
field: Geometric probability
status: proved
checked: CHECKED by hand here, including the compact tail, zero reference mass and normalized scaling. No audit of the final sample bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projection-moments-positive-cap-domination-and-Riesz-estimates-on-the-sphere-September-27-2026/paper.pdf §4 Positive domination by cap measures, one-block proposition, using §3
found: 2026-12-22
---

## Statement

PROVED · On \(S^{d-1}\) let \(\mu_{c,r}\) be uniform probability on the chordal cap of radius \(0<r\le2\) about a unit vector \(c\). Take \(d\) sufficiently large, \(k=p=\lfloor d/16\rfloor\ge2,\ \alpha=(d-1)/2\). Draw \(X\) with \(k\) independent standard normal rows in \(\mathbb R^d\), put \(H=(XX^t)^{1/2}\), and independently take \(Z\) uniform on the unit \(k\)-ball. For finitely many Borel kernels \(K_w(X,y)\ge0\) summing to at most one define
\[
 f_w(s)=\mathbb E K_w(X,Xs),\qquad q_w=\mathbb E K_w(X,Xc+rHZ).
\]
For each \(w\) there are countably many unit centers \(c_i\), radii \(0<r_i\le r\) and \(a_i\ge0\) with
\[
 f_w\mu_{c,r}\le\sum_i a_i\mu_{c_i,r_i},\qquad
 \sum_i a_i(r/r_i)^\alpha\le e^{Cd}q_w^{1-1/p}
\]
for an absolute \(C\). The same majorant works on every measurable set. This is an unnormalized law.

PROVED · The conversion step works on any probability space. For countably many probability densities \(\phi_i\) with costs \(b_i\ge1\) having finite sublevel sets, \(F\in L^1_+\) and \(0\le A<\infty\), domination \(F\le\sum a_i\phi_i\) with \(a_i\ge0,\sum b_i a_i\le A\) is equivalent to \(\int hF\le A\) for every bounded \(h\ge0\) with \(\int h\phi_i\le b_i\) for all \(i\).

## Why it works

PROVED · Use the parent plus finite half-radius nets at radii \(r2^{-j}\). A feasible test makes the rescaled measure \(h\mu_{c,r}\), in coordinates \((s-c)/r\), have mass at most one and ball masses at most \(C^dt^{d-1-\alpha}\). Indeed a ball at \(t\le1/4\) fits, on the support, in a dictionary cap of radius between \(4rt\) and \(8rt\). Multiply the dual price by the cap-volume ratio. Apply the integrated [affine height estimate](affine-heights.md) to \(H^{-1}X\). Passing to uniform ball probability multiplies the density norm by the ball volume to power \(1-1/p\), absorbing \((C\sqrt d)^{k(1-1/p)}\) since \(k\asymp d\). Hölder against the reference experiment gives the displayed price.

CHECKED · A cost-\(A\) sum has \(L^1\) tail at most \(A/B\) beyond cost \(B\). Diagonal extraction and Fatou give norm compactness. Subtract the whole positive cone to obtain a closed convex downward set. A strict separator must be nonnegative and its support value is \(A\sup_i\int h\phi_i/b_i\) by single-atom tests. Normalize by this supremum, or scale arbitrarily if it vanishes. If \(q_w=0\), the test \(1\) forces zero mass.

## Limits

A union of \(W\) outcomes costs up to \(e^{Cd}W^{1/p}\). Fixed dimension three of the SU(2) group manifold cannot support these projection parameters. Only the dual conversion is dimension free. In general the majorant need not have the same total mass or stay in the parent.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth testing on squared slab-kernel residuals after subtracting a rank-one term. Give an atom its worst propagated second-moment cost. The majorant then works simultaneously for all positive continuation tests. First test the constant dual function and whether fine-scale costs diverge on flat holonomies. Applying the exponential factor per link would lose immediately. Open for a gauge-invariant dictionary.
