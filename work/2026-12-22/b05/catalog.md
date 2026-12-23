# Tools by mathematical task

Use [coverage](../../../coverage/2026-12-22.md) to look up a source paper. Each entry below links to a statement, argument, limits and tests. Proof status and the extent of local checking are recorded separately in each file.

## Prove a bound

- **[Charlier bounds with unequal set sizes](../../../tools/charlier-centering.md)**. Improves the leading intersection bound without requiring a uniform row size. *Set sizes are of order square root of the universe and intersections have a fixed integer cap.*
- **[Retuning a squared Jackson filter](../../../tools/retuned-filter.md)**. Approximates an interval by a reciprocal polynomial transmission with one exact integral constraint and quadratic weighted loss. *A dual weight vanishes at both switching points but the conserved weight is nonzero at one.*
- **[Sharp negative curvature cost under a height cap](../../../tools/capped-curvature.md)**. Computes the exact cost of forcing a positive logarithmic-derivative curvature on an interval. *A positive change of variable converts a signed observable into a second derivative divided by height.*

## Test decay or count low-energy states

- **[Counting low-energy states by reversible sector flips](../../../tools/sector-flips.md)**. Converts cheap flips into lower bounds on strictly positive spectral weight and on trace multiplicity. *A local symmetry change may produce a zero mode unless the other sector is separated.*

## Control fluctuations

- **[A dyadic variance bound from boundary-sized fluctuations](../../../tools/tile-variance.md)**. Makes a centered cutting error subextensive in variance even when a perimeter bound is at the fluctuation scale. *A square has independent inputs and its core cancels exactly when isolated in two energies.*

## Pass from local data to a global conclusion

- **[Reverse pairing of multiplicity levels under dilation](../../../tools/reverse-fibers.md)**. Lifts coverage on a quotient circle to an exact additive identity in the original circle. *A dilation crosses a density threshold and individual lifts leave a finite kernel ambiguity.*

## Sum estimates over scales

- **[Mixed-norm summation along a curved strip](../../../tools/strip-shells.md)**. Sums critical extension estimates across arbitrarily many shells without a logarithmic loss. *The transverse oscillation and tangential curvature yield adjustable exponents with opposite scale costs.*
- **[Strong endpoint from disjoint pair masses](../../../tools/pair-mass-endpoint.md)**. Upgrades competing shell bounds to a strong endpoint by retaining the actual energy on each pair shell. *A scale-invariant weak bound loses a logarithm after summing and the input pairs partition.*

## Compare models or observables

- **[Exact moment cancellation for nonlinear phase data](../../../tools/arcsine-moments.md)**. Gives matching minimax rates for recovering a density from one bounded frequency patch. *Taylor continuation loses a factorial and a linearized bad example leaves a nonlinear error.*

## Build an example or a family

- **[Deleting marked points in large polynomial fibers](../../../tools/marked-fibers.md)**. Controls common witnesses after pooling colors by deleting one incident edge for each bad marked witness. *A union bound over bases and values is expensive but exceptional incidences may be deleted.*
- **[Pruning a prefix tree for weighted branching](../../../tools/branching-profile.md)**. Extracts levelwise uniform conditional choices from arbitrary tuples with a total logarithmic gain. *Large support is known but individual conditional entropies vary sharply.*
- **[Random polynomial cuts with a small high-degree block](../../../tools/weighted-cuts.md)**. Makes a random affine intersection finite at a controlled weighted degree cost. *Ordinary Bézout penalizes raising the degree on all coordinates while uniform failure probability is needed.*
- **[Simultaneous projection collapse from complementary divisors](../../../tools/complementary-projections.md)**. Converts many nearby complementary factorizations into a graph with small projections at every prescribed integer slope. *Factors have small relative spread and are coprime within pairs.*
- **[Strict Ising fan-out by two disjoint paths](../../../tools/strict-copy-grid.md)**. Simulates integer bonds by unit bonds while preserving the entire set of ground configurations. *A reduction must preserve degeneracy and local limits under free truncation.*

## Construct a counterexample

- **[A centered Chebyshev sieve on an untested band](../../../tools/centered-band.md)**. Makes a prime-free sequence pass strong divisor tests and a prescribed subpower range of Möbius tests. *One class of observables never reaches a whole band of coordinates.*
- **[Parity switching of translated phase patches](../../../tools/parity-patches.md)**. Makes two positive lenses indistinguishable at finitely many sources for every frequency while separating a prescribed extra source. *Translated local changes acquire known phase characters in an oscillatory integral.*
- **[Recurrent walls of zero frequency](../../../tools/telescoping-wall.md)**. Turns independent endpoint noise into recurrent finite-volume defects invisible to the empirical limit. *One wants to separate almost-sure convergence, convergence on sparse sizes and uniqueness under stationary sampling.*

## Recover structure from constraints

- **[Adding an escape coordinate to a predual](../../../tools/escape-coordinate.md)**. Classifies isometric preduals inside a one-dimensional extension by measuring mass lost under local convergence. *A bounded observable survives along sequences that escape all compact tests.*
- **[Forcing numerator roots by aligning a diagonal](../../../tools/diagonal-poles.md)**. Turns vanishing polygon moments into restrictions on repeated projected coordinates. *A short closed walk projects to a polygon and closure gives low-degree moment equations.*
- **[Separating bulk and boundary in the BV norm](../../../tools/bv-overlap.md)**. Reconstructs the integral and variation terms separately from their sum using extreme points. *Disjoint supports can still have cancelling jumps on a common boundary.*

## Count configurations or detect an imbalance

- **[A coefficientwise Hoffman bound for independent sets](../../../tools/spectral-split.md)**. Bounds every coefficient of an independence polynomial using one spectral endpoint. *An additive error in the Hoffman fraction would overwhelm a sparse count.*
- **[A four-position character for detecting unequal orbit means](../../../tools/terminal-sign.md)**. Detects orbit dependence of an entire family of adjacent-pattern statistics without enumerating orbits. *A zero-mean invariant sees the terminal positions and a single unmatched rank randomizes its sign.*
- **[Batching residue deletions by harmonic weight](../../../tools/modulus-batching.md)**. Uses a graph with small projections to make a set omit one class for every large modulus at small total cost. *A union bound counts the same deletions many times.*
- **[Counting sparse sets by signed neighborhood samples](../../../tools/signed-batches.md)**. Reaches a single logarithm in the independent-set size by using common-neighbor control with variance. *A spectral estimate holds for subsets and sufficiently high codegrees are small.*
- **[Covering residue classes by random unit multiples](../../../tools/conditional-residue-cover.md)**. Bounds the mean coverage of a modular sumset by conditional atom sizes at individual prime powers. *A summand has dependent Chinese remainder coordinates but fresh coefficients can spread each projection.*
- **[Extremal error patterns of quartic Boolean voting](../../../tools/quartic-vote.md)**. Identifies the optimal small-noise Boolean vote of binary degree at most four uniformly in its arity. *A polynomial degree budget constrains fault tolerance and high arity might mask rare failures.*
- **[Propagating an orbit obstruction by first-entry insertion](../../../tools/orbit-fibers.md)**. Transfers unequal orbit sums at one size to larger permutations through a recurrence on pattern counts. *A digit rotation commutes with truncation and individual orbits are expensive to enumerate.*
- **[Reciprocal reweighting of common-apex moments](../../../tools/apex-exchange.md)**. Bounds a fractional moment of extension counts even for highly irregular hosts. *Three overlapping pair constraints share a witness and sampling an edge biases the selected base.*

## Reduce an algebraic problem

- **[Bounding dependence in symmetric polynomial colorings](../../../tools/symmetric-specialization.md)**. Bounds the probability cost of replacing several correlated specializations of a symmetric tensor by independent forms. *A random coloring must respect permutation symmetry while several edges share vertices.*
- **[Compressing a coordinatewise product space](../../../tools/product-subspace.md)**. Records an intermediate product space in subquadratic length with only square-root codimension loss. *Counting flags requires controlling a product without recording both spaces completely.*
- **[Finite lifting of parameterized smooth relations](../../../tools/smooth-relations.md)**. Factors an entire smooth family in a varying kernel through finitely many smooth base columns even at rank drops. *There is one real base variable and no constant-rank hypothesis.*
- **[Recovering a rank loss from a Schur complement](../../../tools/schur-rank-loss.md)**. Bounds a linear residual block using only the generic rank of a rational Schur complement. *A pivot block carries a free scalar parameter and the side blocks share variables.*
- **[Removing constant-rank borders on the projective plane](../../../tools/border-lift.md)**. Lifts generic excess rank at most one to a constant row or column compression. *A three-variable pencil has globally injective and surjective borders.*
- **[Uniform rational factors preserving images at rank drops](../../../tools/rational-image.md)**. Splits a bounded-degree rational curve at its generic rank with uniform derivative control and exact pointwise images. *A generic basis of the column space gives extra vectors at isolated singular parameters.*

## Turn a search into a certificate

- **[A rational moving cutoff for a central value](../../../tools/rational-mellin.md)**. Semidecides nonvanishing using rational arithmetic and dovetails it with a search for positive witnesses. *A modular symmetry pairs two exponential tails and only one side needs evaluation.*
- **[Certifying two end replacements in a grid merger](../../../tools/merger-ends.md)**. Reduces the verification of two local circuit edits to partitions of small total size. *The unchanged prefix is a known grid merger body with independent terminal subcircuits.*
- **[Checking and pruning shifts by column heights](../../../tools/shifted-columns.md)**. Checks a shifted merger exactly and locates never-active gates using integer height tuples. *Boolean columns stay sorted and a whole comparison layer has a common row offset.*
- **[Recovering discarded path costs with pair potentials](../../../tools/projected-potentials.md)**. Certifies a global path maximum using only projected counts and local shape minimizations. *Fine states are expensive but a single transition changes only a few local shapes.*

## Transfer a decision problem

- **[Reading computation time from a free boundary](../../../tools/boundary-computation.md)**. Encodes a machine's output at time n in the unique minimizing spin pair of a free square of radius n. *The local interactions must be fixed while the box size supplies an unbounded input.*
