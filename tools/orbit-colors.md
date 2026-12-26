---
name: Measurable paving by sparse random assignments
does: Color a nonsingular orbit matrix with uniform one-site marginals and a small pinched norm on a prescribed ball with arbitrarily high probability.
use_when: Rooted costs can be summed after adjoining a height coordinate, but mass transport fails for the base measure.
kind: local-to-global
field: Measured equivalence relations
status: proved
checked: Codex checked the cocycle orientation, hazard identity, color symmetry and order of limits. The uniform cutoff estimates are taken from the paper.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §§4–6, Bernoulli coloring theorem | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §§4–5, one-sided version
found: 2026-12-22
---

## Statement

**PROVED** (quadratic paper). Let \(\mathcal R\) be a countable nonsingular measurable equivalence relation on a standard probability space \((X,\mu)\). On an undirected measurable loopless subgraph \(G\) of bounded degree assume the Radon–Nikodym ratios \(\Delta(u,v)\) for moves \(v\to u\) lie in \([K^{-1},K]\) for fixed finite \(K\). Let a measurable field of zero-diagonal Hermitian contractions on \(\ell^2([v]_\mathcal R)\) be supported on \(G\), agreeing up to diagonal unitary conjugation on rerooting. Give the sites in each class independent uniform \([0,1]\) labels, carried along unchanged on rerooting.

For any integer \(r\ge1,\ t>3/\sqrt r\), integer \(m\ge1,\ \alpha,\eta>0\), there exists a measurable \(r\)-coloring on this extension. Conditional on almost every base root its color is uniform. With joint probability \(>1-\eta\), the principal matrix on the radius-\(m\) ball, with different-color entries erased, has norm \(\le160t+\alpha\).

**PROVED** (approximation paper). On the base itself under the same hypotheses, for \(b>2\sqrt{2/r}+2/r,\ \sigma,\rho>0\) there is an \(r+1\) coloring with \(\int[(T_c-(K_0 b+\sigma)I)_+^2]_{vv}\,d\mu<\rho\), where \(K_0\) is a universal buffer and \(T_c\) the full same-color matrix. This conclusion is one-sided.

## Why it works

**PROVED.** In the quadratic construction, each site picks a color and a sign independently, fixing the color only at assigned sites. For each color-sign block take its signed principal matrix with weights \(W^{1/2}\) on each side and subtract diagonal penalties \(tW_v\), raised to \(80tW_v\) after assignment. Sum positive roots of the expected characteristic polynomial. **CITED** mixed determinant bounds of Ravichandran–Srivastava start this cost at zero and detect excessive norm on a completed ball. Deletion quotients allocate a moment \(m_v\) to each site, summing to the cost. [Buffered pinning](buffered-arrow.md) selects a color with increase at most \(24m_v\).

**CHECKED** the normalization. Adjoin height \(s\), move it to \(s-\log\Delta(u,v)\) and use \(e^s\,ds\,d\mu\) with \(W=e^{-s}\). The Jacobian cancels the cocycle. On bounded strips one can sum changes by invariant transport. The paper controls far high weights by [deletion influence](deletion-influence.md), since weight \(>H\) has measure \(1/H\). At fixed upper cutoff the low weights leave every fixed neighborhood by the ratio bound. Uniform local approximation gives homogeneous limits after division by \(W\). The first paper instead compares translated slabs to a common slice to choose a single base color.

**CHECKED** the random update. Freeze minimizing colors, breaking ties with fresh random permutations, then reveal separate independent uniform times \(U\). Change unassigned vertices with \(U<h<1/2\). At threshold \(\theta\) use strict \(U<\theta\). An unchanged site's increment is independent of its actual time conditional on \(U\ge\theta\). Integrate with mask \(1_{U\ge\theta}/(1-\theta)\) on bounded strips **before** passing to an integrated limit. This avoids evaluating an almost-everywhere version on a random diagonal. Locality at radius \(R\) and the chance \(\le |B_R|h\) of nearby updates give \(S'\le(1+24h)S+hg(h)\) for integrated cost, \(g(h)\to0\). Choose total time \(T\) large for ball coverage, then \(h\) small for cost over \(\lceil T/h\rceil\) steps. Fill remaining sites uniformly. Permuting all tie and fill labels permutes outputs, proving the conditional marginals.

## Limits

A good ball at a random root gives no simultaneous global norm conclusion. Uniform marginals do not make output colors independent. I did not reprove the uniformity of the homogeneous limits or the full bad-ball bound.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed as direct paving.** Erasing different-color entries changes the transfer spectrum. Test a rank-one all-ones projection split into equal colors. Every block norm drops to \(1/r\) while the full norm is one. A useful application needs an exact comparison for the missing terms.
