---
name: Removing random exceptional directions one interval at a time
does: Upgrades conditional failure for one past-measurable direction into simultaneous failure for every nonzero direction in a finite-dimensional space.
use_when: Each fixed linear combination fails a regularity test almost surely but a sample-dependent combination might pass.
kind: rigidity
field: Probability and random distributions
status: proved
checked: Codex checked the filtration, measurable selection and dimension argument and tested why unconditional fixed directions fail.
source: https://hexagonmath.org/pdf/2612.07558v1 §6.1 and §§6.3–6.4, Lemma 6.3 and Proposition 6.1, pp. 14–17
found: 2026-12-28
---

## Statement

PROVED in the measure application. CHECKED abstract form. Fix \(1\le D<\infty\), a filtration and ordered intervals \((l_j,r_j)\), \(r_j<l_{j+1}\), \(1\le j\le D\). Let \(L_j\subset\mathbb R^D\) be linear subspaces of coefficients passing the test on interval \(j\). Suppose

1. \(E_{j-1}=\bigcap_{i<j} L_i\) has a measurable nonzero event and on that event admits a unit vector selectable using only \(\mathcal F_{l_j}\). Start with \(E_0=\mathbb R^D\).
2. For any \(\mathcal F_{l_j}\)-measurable unit vector \(u\), \(\Pr(u\in L_j\mid\mathcal F_{l_j})=0\) almost surely.

Then almost surely \(\bigcap_{j=1}^D L_j=\{0\}\), even for directions chosen with knowledge of the full outcome. One may first apply a random invertible change of coordinates common to the intervals if the hypotheses hold **after** the change.

## Why it works

CHECKED. Extend a selected unit vector arbitrarily on the zero event. Whenever the previous space is nonzero, the next space loses at least that vector almost surely. The inclusion is strict, so dimension falls. Only finitely many null events have been used.

PROVED implementation for a random real vector of distributions \(Y\). Inside each interval choose a smaller open interval \(J_j\) with compact closure there. Test whether \(u\cdot Y\) is a finite signed measure on \(J_j\) by requiring
\[
 |u\cdot\langle Y,\phi\rangle|\le M\|\phi\|_\infty
\]
for all real smooth compactly supported tests on \(J_j\), with some finite integer \(M\). Sup norm duality gives the equivalence. Take countably many dense tests on a compact exhaustion. Earlier pairings must be known by the next left endpoint. A common \(M\) suffices for finitely many earlier intervals.

For fixed \(M\) the constraints cut out closed subsets of the unit sphere. Feasibility on any fixed compact subset is measurable by minimizing the maximal violation of the first \(n\) tests over a countable dense subset, then intersecting over \(n\) by compactness. Take the first feasible \(M\), then successively the first closed ball of radius \(2^{-n}\) with rational center preserving feasibility with the previous balls. Their nested intersections with the feasible set select a single point. See [the noise argument](causal-noise.md) for hypothesis 2.

## Limits

CHECKED counterexample. A uniformly random line in the plane almost surely misses each deterministic unit vector. Use that same line at all stages and it survives forever. Once observed, a vector on the line passes with probability one. A dense countable list of directions misses precisely this issue. Neither an approximate inequality with a fixed tolerance nor a cone of favorable signs is generally a subspace. Dimension loss supplies no lower bound on the least singular value. No external Lean proof was replayed.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · open for field separation.** Fix finitely many candidate gauge-invariant insertions modulo exact identities. Use fresh disjoint regions to test for a linear combination with zero response. First condition on earlier tests and check whether the new response has an atom at zero in a surviving direction. Reusing the same gauge orbit, or an exact Ward identity left in the list, can make this fail. Even full rank at each mesh allows singular values to vanish with the cutoff. This is a test for hidden relations in the field dictionary, with no spectral rate.
- **Random distribution regularity. PROVED** in the source even for arbitrary linear combinations of the indicated derivatives. No further named open problem is needed for this use.
