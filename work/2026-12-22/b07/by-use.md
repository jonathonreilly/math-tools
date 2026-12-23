# Find a tool by what it does

These 52 entries are grouped by the library's function tags. The [paper list](../../../coverage/2026-12-22.md) groups them by source. Each entry gives the precise hypotheses and separates the source result from the survey checks.

## Choose a task

- [Bound a quantity](#bound-a-quantity) (4)
- [Detect decay or spectral separation](#detect-decay-or-spectral-separation) (1)
- [Control correlated events](#control-correlated-events) (2)
- [Pass from local information to global conclusions](#pass-from-local-information-to-global-conclusions) (6)
- [Distribute error across scales](#distribute-error-across-scales) (4)
- [Compare two quantities or test a proposed inequality](#compare-two-quantities-or-test-a-proposed-inequality) (5)
- [Construct an example or encode another problem](#construct-an-example-or-encode-another-problem) (8)
- [Break a proposed implication](#break-a-proposed-implication) (3)
- [Force a structure or exclude a symmetry](#force-a-structure-or-exclude-a-symmetry) (3)
- [Count configurations or sharpen a density bound](#count-configurations-or-sharpen-a-density-bound) (3)
- [Transform an algebraic representation](#transform-an-algebraic-representation) (6)
- [Turn a finite computation into a certificate](#turn-a-finite-computation-into-a-certificate) (3)
- [Control definability or shattering](#control-definability-or-shattering) (4)

## Bound a quantity

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Balancing a PPT contraction](../../../tools/ppt-balancing.md) | Two positive partial transposes give a trace-norm bound for the realigned composite in arbitrary finite dimensions. | Separate Frobenius estimates lose a factor because the intermediate marginals differ. |
| [Inverse square root interpolation for marginal gains](../../../tools/inverse-slope.md) | A geometric-mean integral inequality implies convex reciprocal gain. | One controls averages of a nonnegative marginal rate along all chords. |
| [Newton edge divisibility for Hamiltonians](../../../tools/edge-divisibility.md) | A support bound on a Poisson bracket removes degrees from a tangent space. | The ordinary leading monomial leaves a free integer exponent and an edge has split factors. |
| [Typical-count truncation before Fourier squaring](../../../tools/entropy-before-squaring.md) | Biased subset redistribution gives Shannon-entropy decay times a phase average. | Squaring a random subset characteristic function overweights atypical subset sizes. |

## Detect decay or spectral separation

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [One-site resampling to remove diagonal current mass](../../../tools/resampled-current.md) | Resampling a scalar potential separates advanced and retarded boundary products even when only their difference converges weakly. | A transport bound may be exhausted by a zero-frequency atom. |

## Control correlated events

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Collision to uniform color dominance](../../../tools/affine-dominance.md) | Collisions in a fixed window and a shattering bound force nearly monochromatic affine lines and subspaces. | A small-window pigeonhole fact is available but there is no bound on the total palette. |
| [One-port domination under joint tests](../../../tools/positive-port-witness.md) | A one-copy extremum bounds all subset moments of an arbitrarily correlated parallel test. | Conditioning the other ports leaves the same cone but may destroy normalization. |

## Pass from local information to global conclusions

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Common convex tails via exponential damping](../../../tools/common-convex-tails.md) | A single sequence of finite convex averages gives simultaneous almost sure limits of countably many nonnegative arrays. | Different coordinates obey eventual linear identities that separate subsequence choices would lose. |
| [Controlling pair of views](../../../tools/controlling-views.md) | Five forbidden submatrices force a small residual view or a pair whose union all other rows see. | Responses depend on overlapping coordinate sets and local choices must glue. |
| [Leave-one-out heralding](../../../tools/open-port-sampling.md) | A uniform product overlap gives a one-copy success branch despite correlated simulator outputs. | Only destructive informationally complete measurements on the other outputs are available. |
| [One-vector tests for subspace congruence](../../../tools/majority-congruence.md) | Stable majority colors and bounded translation patterns compress arbitrary spans to a bounded number of generators. | Equivalence is known only after adjoining one extra vector. |
| [Restarting a flip process with inert defects](../../../tools/lap-defects.md) (conditional) | An exact visit correspondence and a finite defect test propagate a later lap forever. | A perturbed initial board reaches a known growing orbit with leftover marks. |
| [Trapping across forbidden parameter intervals](../../../tools/capacity-gaps.md) | Gaps in the parameters of confined pasts separate chain reachability from attraction. | Small invariant sets accumulate on a stable set and the parameter drifts off those sets. |

## Distribute error across scales

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [A common measure for subtree projections](../../../tools/subtree-measure.md) | Disjoint square estimates produce a single probability controlling every union of descendant subtrees. | Different tests overlap on a rooted tree and need a common distribution of error. |
| [Exact conditional variance on a dyadic tree](../../../tools/variance-clock.md) | A bounded density splits into a small residual and a martingale with deterministic conditional variances and shrinking support. | Randomness must be revealed adaptively without randomizing the second-moment budget. |
| [Fractional logarithmic smoothing](../../../tools/log-smoothing.md) | Absorbs branch-size perturbations of order n over a power of log n into strict recurrence barriers. | The critical power cancels and the usual inverse-log correction is too small. |
| [Szlenk selection of low-overlap extensions](../../../tools/szlenk-selection.md) | Sufficient ordinal rank yields a chain whose later measures put little mass on earlier path increments. | Persistent overlap would keep producing norm-separated weak-star limits. |

## Compare two quantities or test a proposed inequality

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Arc overlap obstruction to quasiconcavity](../../../tools/arc-contact.md) | A signed pair of planar overlap integrals rules out a lower contact with convex upper level sets. | A comparison extremum involves two thresholds and competing fixed angles. |
| [Dipole testing on a dense subset](../../../tools/neutral-dipoles.md) | A dual form estimate on neutral charges forces oscillation energy on a partially observed torus. | A large active set has unknown geometry and individual probes may vanish on it. |
| [Entropy of a variable-speed product](../../../tools/entropy-clock.md) | A zero-entropy base scales fibre entropy by the largest invariant mean speed, even with stopped clocks. | A dynamical subsystem moves only when a continuous observable is positive. |
| [Rank cost for changing resolvent damping](../../../tools/resolvent-rank-loss.md) | A partially damped finite resolvent lower bound transfers to ordinary damping with a cost proportional to the near-spectrum count. | A damping set is sample dependent and conditioning would invalidate spectral averaging. |
| [Row and column moment bounds on a matching](../../../tools/matching-moments.md) | Sublinear moments controlled on single rows and columns persist on a selected large matching. | A putative embedding has tree-adapted square functions that vanish at each fixed vertex. |

## Construct an example or encode another problem

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Complement monomials in a complete intersection](../../../tools/complement-power.md) | All derivative matrices of a squarefree form appear as multiplication by one fixed power. | A graded algebra must have a prescribed Hilbert series while a map encodes integral ranks. |
| [Cyclic batching of pair and triple operations](../../../tools/cyclic-batches.md) | Four translation templates cover a structured product list once with at most 144 products per batch. | Weights depend on object type and shared operands move under cyclic shifts. |
| [Dual Bernoulli realization of graph norms](../../../tools/bernoulli-graph-pair.md) | Four mixed norms on graph edges give simultaneous complemented copies in conjugate Lp spaces. | Rows, columns and the entire matrix need distinct square-function scales. |
| [Equal-mass steering by an auxiliary flag](../../../tools/steering-balance.md) | Equal-weight k-label steering yields arbitrary probabilities without an extra outcome. | The source can be enlarged by an independent pure pair and all pure sources are tested. |
| [Polynomial realization of a periodic penalty](../../../tools/rotating-penalty.md) | Auxiliary rotating coordinates put an exact integer-lattice penalty into a derivative of a polynomial control system. | Polynomial dynamics must distinguish integer zeros from arbitrarily accurate large approximate zeros. |
| [Saturating partial assignments in derivative matrices](../../../tools/saturated-incidence.md) | A squarefree polynomial converts tape connectivity to a single middle-order rank correction. | Unintended partial configurations swamp the rank signal of a sparse encoding. |
| [Smoothing by regular combinations of point evaluations](../../../tools/evaluation-smoothing.md) | Point samples with possibly singular weights certify the exact flat limit of a local algebra. | The desired inverse system has a basis of finite differences but direct ideal flatness is awkward. |
| [Visit-preserving insertion of path periods](../../../tools/rail-insertion.md) | A scalar cut matches the complete visit list of every site after stretching a periodic segment. | A path drifts through a cut and the local update depends on every earlier visit. |

## Break a proposed implication

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Alternating Orlicz summands](../../../tools/orlicz-split.md) | Splits the power modular into two separable summands each excluding a copy of the original space. | A property of a direct sum is being inferred from its component embeddings. |
| [First destructive readout bound](../../../tools/first-readout.md) | A cap on primitive outcomes gives a diamond-distance obstruction even after arbitrary adaptive postprocessing. | The original unknown system can only be routed whole or measured destructively. |
| [Logarithmic return loop and flat barrier](../../../tools/flat-control-loop.md) | A scalar control reaches both signs through a flat excursion that every positive even-power perturbation destroys. | A finite jet leaves a degenerate signed cost undecided. |

## Force a structure or exclude a symmetry

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Affine derivation descent](../../../tools/affine-descent.md) | A nonzero affine symmetry descending through a plane Keller map forces polynomial invertibility. | A polynomial subalgebra is stable under a degree-preserving vector field. |
| [Determinant-maximizing extension](../../../tools/maximal-record.md) | Pairwise decodability on a fixed marginal selects one universal record before the requests are known. | Compatible witnesses depend on the request and endomorphisms cannot increase volume. |
| [Odd resonance from one-orbit correlations](../../../tools/odd-resonance.md) | A half-wave and nearly sinusoidal signals certify simultaneous odd integer period ratios. | Continuous frequency parameters must encode discrete constraints using only orbit averages. |

## Count configurations or sharpen a density bound

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Marking a prime at a moving cutoff](../../../tools/moving-prime.md) | A monotone maximum over divisor splits has a short-window bound with no divisor multiplicity. | An existential divisor cutoff makes the admissible set disconnected. |
| [Paired links with residual incidence demands](../../../tools/paired-links.md) | Two low-degree links and local ceiling inequalities prune a covering search before the final blocks. | A point-degree budget has little slack and enumerating the remaining blocks dominates cost. |
| [Prefix omissions on smooth divisor tiles](../../../tools/prefix-tiling.md) | Finite forbidden patterns give a global density bound that includes every boundary tile. | Forbidden subsets are preserved under multiplication by an integer. |

## Transform an algebraic representation

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Bidegree exchange by two substitutions](../../../tools/degree-exchange.md) | Transfers a bounded amount of input degree between simultaneous polynomial products. | Two multiplication tensors share input slots and an extra family must change sides. |
| [Integral compression along trees](../../../tools/integral-tree-compression.md) | A symmetric coupling on forest vertices reduces to signed component sums without changing torsion. | An auxiliary incidence block is large and rank over fields would discard prime powers. |
| [Integral context pairing](../../../tools/integral-context-pairing.md) | One integer matrix gives minimal realization dimensions after every scalar reduction. | A multilinear machine must preserve answers to all tree experiments, including over composite moduli. |
| [Lagrange splitting after reciprocal deletion](../../../tools/reciprocal-deletion.md) | One redundant shifted inverse turns a local stabilizer ring into a valuation ring. | A congruence on finite spans has bounded generator breadth. |
| [Six-label cancellation for block multiplication](../../../tools/six-label-filter.md) | A signed tensor product of six small pairings realizes order 2t² multiplication using (t+2)⁶ block products. | Several contractions should share the same grid and the mixed terms need exact cancellation. |
| [Smoothable dual extension for border rank](../../../tools/smooth-dual-extension.md) | A list of coefficient functionals on a smoothable quotient becomes one symmetric tensor with exact border rank twice its length. | A sparse description is available but the multiplication table is exponentially large. |

## Turn a finite computation into a certificate

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Affine endpoint boxes](../../../tools/endpoint-boxes.md) | Strict rational enclosures certify exact transfers for a continuum of input and target states. | A validated integrator gives endpoint error bars but equality is required. |
| [Moving half-space recurrence](../../../tools/moving-halfspace.md) | One period of matching in the forward half-space certifies an indefinitely translating trajectory. | A travelling local process leaves an unbounded trail behind it. |
| [Packed radii certificates with balanced credits](../../../tools/packed-radii.md) (conditional) | Integer cell budgets and explicit analytic bounds isolate distinct zeros of an operator. | Numerical certificates are large and local errors redistribute across cells. |

## Control definability or shattering

| Tool | What it gives | When to try it |
| --- | --- | --- |
| [Artin–Schreier interpolation on additive quotients](../../../tools/artin-schreier-interpolation.md) | A nonzero quotient class realizes arbitrary binary patterns and forces locality under non-shattering. | A Frobenius-stable additive subgroup has many field scalars. |
| [Classlessness upgrades a definability obstruction](../../../tools/classless-obstruction.md) | A tree with no definable branch becomes one with no external branch at all. | All bounded traces of a prospective global witness have internal codes. |
| [Parsimonious triangle table identification](../../../tools/triangle-tables.md) | Compresses many named Boolean tables into one response per pair of addresses without extra satisfying assignments. | Three responses share endpoint tags, so an independent table index on each side is unavailable. |
| [Trace shattering from an injective color window](../../../tools/trace-collision.md) | Non-shattering of one trace formula forces collisions of translated power cosets on a fixed finite subfield. | A power quotient may have infinite index but Frobenius acts trivially on its colors. |
