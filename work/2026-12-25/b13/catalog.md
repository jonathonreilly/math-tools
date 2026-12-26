# Proof tools by task

[Reading record](../../../coverage/2026-12-25.md) · [Two Yang–Mills tests](transfer.md)

ARGUED. Start with the input you have. Each link gives hypotheses, proof, limits and an application test. The status describes the source or local result as specified in the card. A proved source does not certify a suggested application.

## Bound

- [A trapezoid error for Gaussian replacement at a kink](../../../tools/hinge-stein.md) · proved  
  Improve Gaussian replacement to order one over sample size for convex piecewise linear tests of fair sign sums. A maximum or range has a few changes of slope and the usual Lipschitz bound loses a square root.
- [Centered insertions into a matching expansion](../../../tools/matching-insertions.md) · proved  
  Control a finite Wick expansion with a singular inserted kernel uniformly in particle count. A generator is too singular to square but its time integral is small in a product norm.
- [Finite renewal dual for a triangular window](../../../tools/renewal-ramp.md) · proved  
  Reproduce every translate of a one-sided ramp on a finite interval with an explicit boundary energy. Cauchy–Schwarz loses a boundary term of the same order as the desired improvement.
- [Gaussian projection of a spin transition amplitude](../../../tools/gaussian-path-projection.md) · proved  
  Remove the variance damping exactly and reduce the relative error of a lowest-degree path sum to parity counts. A short-time Taylor term is too large because higher orders contain correlated repetitions of the same edges.

## Decay and gaps

- [Bounding charged eigenvalues by overlap of shifted bridges](../../../tools/sector-bridge.md) · conditional  
  Turn an average overlap of endpoint shifts and a neutral contraction into an upper bound on every charged eigenvalue. A finite symmetry splits a positive transition into sectors, but charged eigenfunctions might concentrate on exceptional orbits.
- [Completing coset directions before spectral restriction](../../../tools/projective-completion.md) · proved  
  Bound nonprincipal incidence singular values by adding missing directions and identifying an induced subgraph with controlled spectrum. Incidence recursions encode nilpotent matrix increments but one projective chart is missing.
- [Oscillatory cancellation at fixed endpoints](../../../tools/fiber-cancellation.md) · proved  
  Convert a derivative small-ball estimate on paths with identical endpoints into decay against rough test functions. Changing the path changes the phase while the terminal observable stays fixed.
- [Rank bounds by a normalized quadratic lift](../../../tools/invariant-rank.md) · proved · revision  
  Use ordinary endpoint mixing to bound how many singular directions survive arbitrary bounded path weights. Conditioning on the endpoints of a random path leaves a bounded scalar multiplier of a Markov transition.
- [Torus tests for overlap loss with missing directions](../../../tools/two-axes.md) · conditional · revision  
  Bound a conditional Hellinger loss using two fixed axes or any positive-area family of SU(2) commutator axes. Only exterior-dependent sets of directions admit a uniform cost estimate.

## Concentration

- [Overlap moments of Gaussian matchings](../../../tools/matching-overlaps.md) · proved  
  Compute the covariance of squared permanents or hafnians from shared index sets. A sum of many dependent matching weights must concentrate on average.

## Local to global

- [A root-independent permutation at the boundary of a tree](../../../tools/tree-root-flip.md) · proved  
  Build an equivariant comparison at infinity whose interior discrepancy is exactly one fixed vertex. A construction requires a root but changing the root alters only finitely many choices.
- [Boundary contact with a fixed paraboloid opening](../../../tools/fixed-opening.md) · proved  
  Trade a small approximation error for arbitrarily small bad measure without increasing the contact opening. A dyadic iteration must beat a growth constant that itself depends on the opening.
- [Finite certification of hidden excursions](../../../tools/excursion-moments.md) · proved  
  Certify every return moment after replacing a hidden network using a finite test on its visible span. The exterior is known and the new interior may have arbitrarily many invisible degrees of freedom.

## Multiscale

- [Exact endpoint energy of a time slab](../../../tools/slab-energy.md) · proved  
  Eliminate piecewise linear interior time nodes and retain the two exact endpoint multipliers. A coarse problem needs a norm that stays accurate when high spatial modes are unresolved in time.

## Comparison

- [Boundary switching at fixed output](../../../tools/last-feasible-root.md) · proved  
  Select the optimal branch of a two-device system even when the upper load curve folds. A shared control trades a monotone saving against two attainable input bounds.
- [Collinear tests for a coupled Gaussian drift](../../../tools/collinear-score.md) · proved  
  Decide whether adding a velocity-derived drift and diffusion preserves an interpolation law on a time interval. A coupling has correct endpoints but stochastic and deterministic evolution disagree.
- [Comparing quantum walks by compressed moments](../../../tools/walk-gram.md) · proved  
  Replace a coherent walk implementation without paying a linear error for an orthogonal catalyst defect. Branch states are inaccessible but their compressed dynamics obey a common recurrence.
- [Excursion scaling for weakly bent rods](../../../tools/rod-excursion.md) · tested-only  
  Collapse the relative packing loss by scaling a small bending angle by the aspect ratio. A small change in arclength disrupts line contacts well before alignment is lost.
- [Global contact before local instability](../../../tools/bregman-contact.md) · proved  
  Locate the first rate–distortion transition by minimizing an entropy cost per unit saving. A local Hessian suggests a threshold but a displaced atom may enter earlier.

## Construction

- [Positive block closure from two reference scales](../../../tools/two-radius-closure.md) · tested-only  
  Combine a diffusive response at one scale with an attenuated transport block at another while preserving strict positivity. Different channels sample different geometry and a fitted cross term risks a negative Schur complement.

## Counterexample

- [A local parity obstruction to exact gauge links](../../../tools/parity-purity.md) · proved  
  Rule out a sharp parity-flipping link using the purity of a bosonic Gaussian marginal. A proposed exact enlargement must realize link eigenvalues inside an existing oscillator space.
- [A simplex lift that defeats residue refinements](../../../tools/simplex-gram-lift.md) · proved  
  Extend every scalar feasible energy to a Gram matrix meeting all cyclic difference caps. A proposed improvement adds positive semidefiniteness and aggregate shift bounds to a scalar relaxation.
- [Loss of path affinity under fixed center-twist extensions](../../../tools/ribbon-overlap.md) · conditional  
  Use a parity obstruction on a cylinder to force asymptotic singularity of every fixed left and right link rotation implementing opposite boundary twists. A proposed lower bound on endpoint overlap comes from shifting all interior links by predetermined group elements.
- [Moment obstruction to a symmetric convolution root](../../../tools/symmetric-root-test.md) · proved  
  Rule out near saturation by forcing a limiting autocorrelation whose symmetric square root has an impossible moment matrix. A sharp relaxed kernel may fail to come from a nonnegative symmetric window.
- [Two valuations agreeing through the faces of a flat mesh](../../../tools/star-torus.md) · proved  
  Keep every edge and triangle cost fixed on a periodic grid while changing the global alternating sum by the inverse mesh squared. An extended observable is inferred solely from its restrictions to proper faces.

## Rigidity

- [Bounding all height contours at the first large span](../../../tools/first-span-contours.md) · proved  
  Turn an exclusion on repeated directed color changes into a recurrent height on every long grid interval. A planar three-coloring admits a height lift but no height is known to recur.
- [Detecting Euclidean lattice flats from two steps](../../../tools/two-step-flat.md) · proved  
  Force a translation-invariant lattice distance in a CAT(0) space to be quadratic from equality on doubled generators. Only short straight segments are known to be geodesic, but the pair distances are stationary.
- [Eliminating affine drift by a conditional self-product](../../../tools/affine-fiber-collapse.md) · proved  
  Force an invariant distribution over each base point to be a single graph without assuming finite moments. A common affine translation obstructs a recurrence argument in a hyperbolic fiber.
- [Freezing logarithmic relations before taking a limit](../../../tools/fixed-log-relations.md) · proved  
  Force infinitely many changing multiplicative configurations onto a fixed algebraic curve using covolume and two tangent directions. Logarithmic points grow with a parameter while their lattice has comparable area.

## Counting

- [Signed pair choices on a laminar forest](../../../tools/laminar-pair-signs.md) · proved  
  Replace a signed sum over endpoints and repeated labels by one matching and a product of integer capacities. Each selected pair has two placements of opposite sign with nested or disjoint eligibility intervals.

## Algebraic

- [Harmonic selection of projective anchors](../../../tools/harmonic-anchors.md) · proved  
  Find coordinates in which quartic coefficient tests distinguish projective configurations with two marked points. Direct symmetrization cancels and many coefficients of an orbit polynomial may vanish.
- [Reading graded elementary divisors from Lefschetz symmetry](../../../tools/lefschetz-blocks.md) · proved  
  Recover exact divisibility layers from a graded cokernel with a centered Lefschetz action. Several isomorphic constituents make it unclear how much changing a lift can raise its order.
- [Twisted orbit cancellation for Brauer traces](../../../tools/twisted-trace-lift.md) · proved  
  Recover a lifted trace on fixed labels from a high power twisted by a permutation. A trace equality modulo a prime loses multiplicities and the lifts commute with a permutation.
- [Variance coordinates for colliding atoms](../../../tools/two-atom-variance.md) · proved  
  Remove singular mixture weights and factor out variance before optimizing a two-point law. An atom of vanishing mass and a pair of merging atoms compete at the same threshold.

## Computation to proof

- [Certifying braids with moving root disks](../../../tools/braid-tubes.md) · proved  
  Turn approximate paths of polynomial roots into a certified braid of straight segments. The root ordering is uncertain and matching roots at sampled endpoints can miss a crossing.
