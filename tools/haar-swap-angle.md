---
name: The sharp angle between gauge averaging and link swaps
does: Compute the exact contraction at product Haar and exhibit its failure at large Wilson coupling.
use_when: Two replicas have independent vertex symmetries and one can forget link labels independently.
kind: comparison
field: Lattice gauge theory and compact groups
status: proved
checked: Codex checked the matching bound, square eigenvalues and defect estimator scales by hand. The reflected face estimate is taken from the paper.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 59–60 and 63–67, equations (15)–(16))
found: 2026-12-26
---

## Statement

PROVED. Put independent Haar variables for a compact group on two copies of each positive edge of a periodic hypercubic graph of dimension at least two, with even sides at least four. Let \(G\) average the vertex gauge action independently in both copies and \(S\) average the two link orders independently per edge. On centered \(L^2\), for least dimension \(d_*\) of a nontrivial complex irreducible representation,
\[
 \|SG\|^2=(1+6d_*^{-2}+d_*^{-4})/8 .
\]
Thus it is \(41/128\) for SU(2) and one for a group with a nontrivial character of dimension one. Exclude the trivial group.

PROVED negative control. For two independent four-dimensional SU(2) Wilson copies with density proportional to \(\exp[-\beta\sum_p(1-\operatorname{tr}U_p/2)]\) per copy, on dyadic tori of sides at least four, replace \(S\) by conditional expectation onto the unordered link pairs. In the interacting norm, the squared norm on centered gauge-invariant functions is at least \(1-C\beta^{-3/2}(\log\beta)^{7/2}\) for sufficiently large \(\beta\), uniformly in those sizes.

## Why it works

CHECKED. Decompose by edge pairs with zero Haar mean in each active pair. Gauge invariance precludes a degree-one vertex. For \(m\) vertex-disjoint active edges, the reduced density of a normalized invariant vector commutes with all endpoint actions independently. CITED Peter–Weyl and Schur. The left-right actions are multiplicity free per link, so the reduction is a mixture of normalized identities on representation blocks. Each pair contributes normalized swap trace zero for distinct labels and \(1/d^2\) for identical labels of dimension \(d\). Both cannot be trivial. Dropping other commuting projections gives \(((1+d_*^{-2})/2)^m\). For \(m\ge3\) use \((1+x)^3\le1+6x+x^2\) on \([0,1]\).

For smaller matching, the bipartite matching theorem gives a cover of size at most two. Minimum degree two and at most two common neighbors force a square. On the gauge-invariant loop characters with distinct labels only the constant masks survive, giving at most \(2/16\). For equal nontrivial labels, Schur orthogonality costs \(1/d\) at every change of swap choice around the square, by identifying the two formerly free vertex indices. The 16 masks give counts \(2,12,2\) with \(0,2,4\) changes. The least-dimensional square attains the bound.

## Limits

CHECKED mechanism under the paper's local probability bounds. At large \(\beta\) take \(F\) to be \(\beta\) times the sum of the two true face losses. Its variance stays bounded below. A conditional link tilt \(e^{hn\cdot u}\) on the unit three-sphere with \(0\le h\le6\beta\) has variance at least \(c/(1+h)^2\) along every unit direction. In the axial variable \(z\), two separated fixed subintervals of \(h(1-z)\in(0,1)\) retain positive probability for \(h\ge2\) by its density proportional to \(e^{-v}\sqrt{v(2-v/h)}\). The transverse variance is \(E(1-z^2)/3\).

Minimize \(F\) over the eight complementary choices on that face. With \(\delta=48\log\beta/\beta\), improving upon two true losses at most \(\delta\) requires a false product of loss at most \(2\delta\). An unmatched vertex gauge makes it Haar, of probability \(O(\delta^{3/2})\). The paper's reflection bound charges a bad true face \(O(\beta^6e^{-\beta\delta/4})\). Thus squared estimation error costs \(O((\beta\delta)^2\delta^{3/2}+\beta^8e^{-\beta\delta/4})\). Conditional expectation can only improve it.

## Tried on

- Yang–Mills (2026-12-26). PROVED failure of a uniform transfer of the Haar angle to the Wilson law. It passes the abelian discrimination test at Haar, then fails the cutoff test on one face. ARGUED. A revised projection must remove such local face predictors or change the observation. Test their conditional variance first. This angle is not the physical translation gap.
