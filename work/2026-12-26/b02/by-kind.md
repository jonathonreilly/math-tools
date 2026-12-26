# Proof tools by use

The [paper ledger](../../../coverage/2026-12-26.md) gives sources in batch order. PROVED records what the paper argues. The scope of each CHECKED step is on its card. The two conditional entries are local extensions.

## Derive bounds

- [Delayed XOR reads for two-input gate elimination](../../../tools/delayed-xor.md) · PROVED. Makes two gates constant without paying to compute the substitution and forces five gate deletions. *Use when* — Complementary input pairs have the same residual function and ordinary restrictions save too few gates.

- [Hessian control by a modulus-weighted Fourier tail](../../../tools/dini-hessian.md) · PROVED. Pays for a growing multiplier by increments of its squared dyadic envelope. *Use when* — An endpoint L¹ Laplacian estimate must absorb two differentiated velocities.

- [Nonlinear absorption budget from a diagonal response](../../../tools/passive-channel.md) · PROVED. Turns a low-frequency slope into a weighted nonlinear bound on a whole row or column loss. *Use when* — A contractive scattering operator mixes modes but each diagonal response is positive real.

- [Recovering an inverse-square zero sum on a closed disc](../../../tools/circular-zero-sum.md) · PROVED. Extracts a signed quadratic zero statistic from two upper growth bounds without separating boundary zeros. *Use when* — The analytic function has a removable Gaussian growth term and may vanish on the counting circle.

- [Shannon entropy gap from a shared parity matrix](../../../tools/moment-entropy.md) · PROVED. Bounds the entropy difference of two binary laws from the number of jointly testable parities. *Use when* — Observations contain every pairwise union from some large family of subsets.

- [Sharp recovery from compatible increments](../../../tools/compatible-increments.md) · PROVED. Bounds the enclosing radius of third derivatives using pairwise increment errors and individual fourth derivative caps. *Use when* — A vector-valued inverse problem gives differences of histories with an unknown shared trend.

- [Tensor powers for packing normalized polynomial outputs](../../../tools/projective-packing.md) · PROVED. Bounds covering numbers of normalized multilinear images even arbitrarily close to the zero locus. *Use when* — Postselection or division by a tiny norm invalidates parameter rounding.

## Test decay and spectral gaps

- [A bounded likelihood test on nested separators](../../../tools/opposite-shell.md) · CHECKED, conditional. Bounds endpoint dependence by a terminal information cost and the price of approximating one bounded function on each intervening shell. *Use when* — Rare likelihood spikes make mutual information expensive and nearby separators share many irrelevant variables.

- [Local jump exclusion on the support of a right limit](../../../tools/right-limit-jump.md) · PROVED. Forces Taylor coefficients to vanish under pointwise partial-sum bounds on an arbitrary closed singular set. *Use when* — Analytic continuation is known off an exceptional set with no measure bound.

- [Repeated odd flips with disjoint energy changes](../../../tools/odd-gibbs-flips.md) · PROVED. Bounds an odd observable by a product of flip biases even when the flipped spin sets overlap. *Use when* — Many transformations change the same test and charge distinct local interaction terms.

## Control large responses

- [Logarithmic gain from repeated tree response](../../../tools/critical-tree-tail.md) · PROVED. Bounds the number of large coordinates by averaging tests propagated to successive generations. *Use when* — Individual edges contract but the sum of squared child coefficients can equal one.

## Pass from local to global information

- [Common good sets for short secants](../../../tools/shared-secants.md) · PROVED. Recovers signed increments over sparse moving unions from approximate derivatives almost everywhere. *Use when* — The interval lengths can be tiny relative to the displacements of both endpoints.

- [Entropy contraction from independent boundary records](../../../tools/shell-entropy.md) · PROVED. Bounds interior relative entropy by the cost of a larger change of measure divided among many separating boundaries. *Use when* — One reference Gibbs law has local sampling certificates that sometimes leave sites unresolved.

- [Finite amplitude nets for entropy across separators](../../../tools/packed-shell.md) · CHECKED, conditional. Converts mean squared error of a finite family of amplitudes into a dependence bound with only a logarithmic charge for family size. *Use when* — Conditional densities can spike but their square roots admit a small net and each fixed probe can be controlled on many shells.

- [First returns after deleting inert singletons](../../../tools/inert-singletons.md) · PROVED. Reduces a growing partition dynamics to a fixed graph with affine cycle lengths. *Use when* — A large pile sheds one singleton per step until it reaches a bounded interaction range.

- [Four-string test for rooted curve arrangements](../../../tools/four-string-planarity.md) · PROVED. Certifies spherical realizability for arbitrary word length by finite automaton closure. *Use when* — Pair rotations and triple encounter comparisons are determined by finite memory.

- [One convex tail for countably many derivatives](../../../tools/tail-gradients.md) · PROVED. Turns value convergence on a parameter box into simultaneous almost-everywhere derivative recovery by convex tails. *Use when* — Minimax values converge but their gradients can oscillate with the index.

## Control interacting scales

- [Maximal moments with an independent collar](../../../tools/collar-moments.md) · PROVED. Bootstraps a second-moment estimate to all finite moments for maxima over exterior completions. *Use when* — Rare annular events permit large child contributions, with only boundedly many overlap classes.

- [Riccati law for ordered positive layers](../../../tools/ordered-strain.md) · PROVED. Turns triangular damping by previous layers into an exact singular coefficient for the total. *Use when* — Each positive scale is damped by the accumulated contribution of all larger scales.

## Compare laws or configurations

- [Moment cells for gluing root configurations](../../../tools/arc-moments.md) · PROVED. Matches exterior logarithmic potentials uniformly with a subexponential number of cells. *Use when* — Independent point sets on adjoining arcs must behave like repeated copies to outside observers.

- [Reversible paths through unconstrained configurations](../../../tools/reversible-rerouting.md) · PROVED. Randomizes marked order without biasing a uniform constrained ensemble even when intermediate states leave it. *Use when* — A desired permutation of segments can be built from many reversible local switches.

## Construct examples and samplers

- [Binary offsets in an inverse-trace colouring](../../../tools/inverse-trace-box.md) · PROVED. Doubles three field axes while excluding every monochromatic two-by-two-by-two box. *Use when* — Taking a difference along one axis removes two offsets and creates a forbidden affine plane.

- [Marginal compression by balanced column permutations](../../../tools/balanced-readout.md) · PROVED. Changes observable entropy while preserving energy counts, column sums and designated joint distributions. *Use when* — A local hidden register selects a readout inside disjoint bounded rectangles.

- [Optimal binary layers under a mixed variation budget](../../../tools/indicator-lift.md) · PROVED. Converts a continuum indicator lifting problem into convergent finite linear programs with attainment. *Use when* — A fractional density must be realized by sets while controlling products of signed differences.

- [Sign changes as random Hurwitz coefficients](../../../tools/hurwitz-signs.md) · PROVED. Samples a uniform stable slice by independent one-dimensional draws and gives its coefficients as a conditional law. *Use when* — A high power of the coefficient norm weights a stability volume.

## Identify obstructions

- [Coarea obstruction from long inverse images](../../../tools/long-fibres.md) · PROVED. Forces nonintegrability by combining long fibres with a shrinking image and two integral budgets. *Use when* — A topological obstruction forces long lifts of circles around an unknown centre.

- [Invisible interactions on unions of lines](../../../tools/hidden-plaquettes.md) · PROVED. Constructs a binary Gibbs field indistinguishable from fair coins on any prescribed number of lines. *Use when* — Testing many straight sections may still miss high-order local dependence.

## Prove rigidity

- [Complex rescaling of a sum of moving quotients](../../../tools/quotient-blowup.md) · PROVED. Bounds a holomorphic coefficient even when its defining ratios have moving poles. *Use when* — Several projective variables satisfy a common linear system and only their sum is regular.

- [Uncapping and interpolation on rigid stars](../../../tools/uncap-stars.md) · PROVED. Counts only vertices supporting facet dependencies when bounding parallel redrawings. *Use when* — Evaluations are independent globally but many vertices lie on pyramidal facets.

## Count with structural constraints

- [Parity correction to rectangle convexity](../../../tools/parity-rectangles.md) · PROVED. Adds an unavoidable integer variance term to a monochromatic rectangle count. *Use when* — Balanced pair counts would require too many column pairs to have opposite parity.

- [Short relations on an unknown subspace](../../../tools/relation-witness.md) · PROVED. Replaces a union over binary subspaces by a union over sparse relations and fresh indices. *Use when* — Many short collisions must vanish on some adaptively chosen subspace.

- [Weighted pruning of tree embeddings](../../../tools/stationary-pruning.md) · PROVED. Extracts many disjoint extensions with controlled loss in an irregular bipartite graph. *Use when* — The degrees vary too widely for counting restrictions by cardinality.

## Exploit algebraic structure

- [Exterior powers for sums and intersections of socle quotients](../../../tools/socle-arrangements.md) · PROVED. Replaces a family of quotient fibres by one arrangement with explicit dimensions and a distributivity test. *Use when* — Quotients range over lines in the socle of one finite plane algebra.

- [Linear valuation loss for integral tensor generation](../../../tools/polarization-denominators.md) · PROVED. Converts bounded rational generation into a uniform multiplier for products of integral invariants. *Use when* — Rational spanning on short blocks is known but integral saturation may deteriorate with tensor length.

- [Pure leading powers from barycentre constraints](../../../tools/barycentric-powers.md) · PROVED. Produces a finite free basis from nonlinear equations and transfers multiplicities through singular fibres. *Use when* — Every competing monomial has its indices centred on the index of the equation.

- [Spectral denominators from the trace dual](../../../tools/trace-dual-splitting.md) · PROVED. Bounds denominators of every eigenspace projector by a single lattice pairing. *Use when* — Eigenvalue differences are nonunits and ordinary interpolation loses many powers of a prime.

- [Symmetric interpolation on an opposite-shift slice](../../../tools/parity-interpolation.md) · PROVED. Recovers three simultaneous shifts modulo a prime cube from three scalar values and one parity identity. *Use when* — A terminating series acquires reflection parity when two parameters shift in opposite directions.
