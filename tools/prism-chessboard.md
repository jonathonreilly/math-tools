---
name: Chessboard estimates for displaced cubes
does: Bounds simultaneous bad events in separated cubes with a loss in only the transverse directions, even when the cubes are off a common grid.
use_when: A one-tile reflection estimate is available and coloring the supports by all residues wastes most of its exponent.
kind: comparison
field: Reflection positivity and lattice statistical mechanics
status: proved
checked: CHECKED the slab argument and exponent bookkeeping below on paper. The prism bound is derived here. No Lean run or unconditional Wilson application.
source: https://github.com/ernestyalumni/mathphysics/blob/20360e4715614b1c508fd506cdbc852e027dedf4/docs/plans/yang-mills-mass-gap/notes/YM-GLUE8s-static-domination-suffices.md · §9, Proposition 5 and corrected Corollary 6. Compare https://arxiv.org/pdf/2206.01276#page=28 · Lemma 3.4 for aligned grids.
found: 2027-01-01
---

## Statement

**CHECKED · Derived estimate.** Use a periodic $d$-dimensional model in integer cells. Require translation invariance, coordinate reflections and an exact slab transfer representation in each direction. A free layer has the same symmetric Hilbert–Schmidt kernel $S$ at every step in that direction. Tests on closed slabs multiply into the slab kernels, reflection across the end wall takes adjoints, and cyclic products integrate by trace. Assume bounded kernels for positive integer widths and positive finite partition function. These hypotheses hold on ordinary periodic Wilson boxes with unmodified nonnegative weights and site-plane cuts. Give wall factors half weight in each adjacent slab.

Take integers $h\ge1$, $b\ge2h-1$ and side lengths $n_i$ divisible by $2h$, also by $2b$ for $i<d$. For each event $E_j$ on a closed cube of side $h$, let $a_j$ be the probability of all its reflected copies on the full $h$-grid rooted at that cube, raised to $1/B$ for $B=\prod_i(n_i/h)$. Let the lower corners of the cubes be integral and pairwise at periodic sup distance at least $h$. Then
$$
 P\left(\bigcap_j E_j\right)\le\prod_j a_j^{(h/b)^{d-1}} .
$$
For $h=5,d=4$ the exponent is $1/8$ at $b=10$, or $125/729$ at $b=9$.

## Why it works

**CHECKED.** In a cyclic coordinate of length $n$, restrict disjoint strips of width $w$ dividing $n/2$, leaving gaps of lengths $g$. Apply Schatten Hölder with powers $n/w$ and $n/g$, skipping zero gaps. Each restricted factor $A$ costs $(\operatorname{Tr}(A^*A)^{n/(2w)})^{w/n}$. A gap costs $(\operatorname{Tr} S^n)^{g/n}$. The unrestricted partition function cancels after division. This bounds a joint event by a product of fully reflected strip probabilities to power $w/n$. Common wall variables are integrated once.

Form prisms of width $b$ in the first $d-1$ axes and full last length. Retain corners in the first $h$ positions of each transverse interval. The cubes fit. Within any prism all retained last-axis intervals are interior-disjoint. Apply the strip inequality along transverse axes to disseminate each prism, with exponent $1/\prod_{i<d}(n_i/b)$. Then disseminate individual last-axis strips across the copies of that prism, gaining a power $h/n_d$ per original event. In each transverse axis the pattern for this one event consists of $n_i/b$ occupied strips of width $h$ with free gaps. Their fully reflected probabilities agree by translation or reflection. The strip inequality packs them to pitch $h$ at power $h/b$. Thus the total exponent on the full-grid probability is $1/B$ per retained event. Drop unretained tests, multiply the bounds for all shifts and take the geometric mean. Each corner was kept for fraction $(h/b)^{d-1}$.

## Limits

**PROVED · Source.** For a common translation-covariant event and $h=5$ on cells of $L$ sites per side, the source controls $a_j$ by $Z_{10L}(E)^{1/2^d}\exp[-p_{\rm low}(5L)^d]$ with $p_{\rm low}$ a lower bound on infinite-volume pressure per site. Here the numerator forces every reflected event. The paper uses exponent $5^{-d}$ for displaced supports. **CHECKED.** The new argument needs uniform free slab kernels. Translations in place of reflections, a conditioned sector, or nonlocal constraints across free gaps need a separate proof.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** For bad surroundings on the radius-two cells of the four-dimensional Wilson field, compare $\log P_{10L}(\text{all reflected})+\log Z((10L)^4)-p_{\rm low}(10L)^4$ with $(16/\alpha)\log z_0$, $\alpha=(5/b)^3$. If it exceeds that threshold this certificate fails. An influence bound for every partial pinning of the neighbor cells and a physical bound on cell size are still needed. This concerns a covariance route.
