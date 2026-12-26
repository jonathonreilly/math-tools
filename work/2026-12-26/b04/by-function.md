# Find a proof tool by its use

[Paper-by-paper coverage](../../../coverage/2026-12-26.md) · [Yang–Mills tests](transfer.md)

The 34 paper entries give the hypotheses and identify the parts checked here. The conditional entry develops a separate argument from two of those methods and the existing replica construction.

## Bounds · 7

- [A resolvent remainder from nonorthogonal plane waves](../../../tools/resolvent-deficit.md) — Improve the phase-space upper bound for a Dirichlet Riesz mean by the mass lost through a full-space resolvent. *Use when* — Inside and outside trial frames both resolve the identity but cease to be orthogonal on the domain.
- [An exact product inequality for three marked distances](../../../tools/three-mark-product.md) — Bound a mixed moment by three marginal second moments under any bias on the order of three independent uniform positions. *Use when* — Pair tests ignore the choice of arc and the positions are random order statistics with reassigned labels.
- [Charging a boundary by reflected two-site patterns](../../../tools/reflected-dimers.md) — Convert a reflection inequality on different occupied spaces into an explicit penalty per missing bond. *Use when* — Filling a reflected half duplicates favorable terms but empty sites change the Hilbert space.
- [Entropy cost of forgetting edge orientation](../../../tools/edge-orientation.md) — Bound residual uncertainty about a directed edge by dependence of its endpoints and entropy of the second endpoint. *Use when* — Each observed pair is unordered and its entries must differ, even conditional on other data.
- [Fourth trace from disjoint codegrees](../../../tools/codegree-split.md) — Reduce control of a fourth spectral moment to a weighted matching of disjoint endpoint pairs. *Use when* — One can estimate simultaneous common-neighbor counts only for disjoint pairs.
- [Matching a boundary profile to a weighted Hardy inequality](../../../tools/matched-wall-weight.md) — Absorb a bilinear boundary-layer error with the same positive weight used to build the trial profile. *Use when* — Both traces vanish on the wall and the normal Jacobian has a controlled logarithmic derivative.
- [Surface energy from opposite spectral bands](../../../tools/spectral-surface.md) — Bound the Dirichlet cost of a spatial mask by the energy excess of any admissible one-body density. *Use when* — A mask dominates a positive contraction and separates occupied from empty energies.

## Decay and gaps · 5

- [A spectral window with a heat-weighted error](../../../tools/shifted-heat-filter.md) — Recover localized spectral counts from integer heat traces without multiplying an approximation error by the entire dimension. *Use when* — Early times are unusable but a later trace is bounded and a stretch of moments is available.
- [Bounding an odd component by paired rectangles](../../../tools/paired-seam-bounds.md) · **Conditional synthesis** — Convert local overlap ratios on a path and its reflection into an upper bound on the odd component at the endpoint. *Use when* — A signed mixed response is large on one square but can cancel against its reflected partner.
- [Interaction of two deleted regions by interpolation](../../../tools/deleted-set-interaction.md) — Control a four-partition-function ratio by summable correlations of individual spins along a two-parameter deletion. *Use when* — Removing two separated sets changes many edges but the separate surface costs should cancel.
- [Multiplying small correlations by conditional centering](../../../tools/separated-excitations.md) — Force one factor of smallness per separated region plus an explicit factorization error. *Use when* — An observable has small conditional means whenever any one of several regions is forgotten.
- [Symmetric projectors from all local decoder schedules](../../../tools/decoder-ranges.md) — Transfer a frustration-free gap through an isometry while enforcing translation and on-site symmetries. *Use when* — A bounded-depth decoder is correct on the whole ground space for every schedule but is asymmetric on excited states.

## Concentration · 1

- [Budgeting exceptions by distant overlap](../../../tools/distant-overlap.md) — Separate heavy concentrations at total cost independent of the number of time windows. *Use when* — Each test sees a weighted subset and distant tests have small intersections.

## Local to global · 1

- [Tensor descent for weighted pointwise averages](../../../tools/tensor-descent.md) — Lift base convergence to a finite-rank extension by making every differenced inner product a base observable. *Use when* — Translated factors live in finite fiber bases and shifted weight products stay in the test class.

## Multiscale arguments · 1

- [Recovering a logarithm from almost-period sets](../../../tools/almost-period-scales.md) — Obtain a logarithmic lower bound for Fourier projection leakage without smoothness or finite perimeter. *Use when* — A translation deficit is subadditive on both sides of a Fourier pair.

## Comparison · 3

- [Deleting a state while preserving the starting and charging law](../../../tools/trace-payment.md) — Reduce a reversible cover-cost problem by one vertex while retaining separate first and last payments. *Use when* — A variational choice gives the same law to starting vertices and occupation charges.
- [Detecting shape dependence by subdivided cycles](../../../tools/cycle-shape-tests.md) — Realize dependence of circular shapes as covariance of two products of comparison signs. *Use when* — The observations are ordered positions with separate rotation and reflection symmetries.
- [Sorting two fields at no entropy cost](../../../tools/entropy-sorting.md) — Convert relative entropy to a bound on discordant coordinates under a strictly attractive projected density. *Use when* — Two laws are cheap relative to the same interacting measure but neither is known to dominate.

## Construction · 2

- [Longest visible prefix at a path join](../../../tools/prefix-joins.md) — Bound every surviving run after recursive joins using two local omissions per edge. *Use when* — Several versions must use one deterministic rule at both ends of each join.
- [Reversible repair through an uncovered clique](../../../tools/open-reserve.md) — Complete a near triangle decomposition with a short decoding record by moving defects into a reserved clique. *Use when* — A partial triple system leaves a dense reserve and a clean pool of helper vertices.

## Counterexamples · 1

- [Star attachments realize independent affine shifts](../../../tools/star-specialization.md) — Turn correlated cycle signs into nonreal roots of a single averaged characteristic polynomial. *Use when* — The two blocks can be decorated separately but must share one spectral variable.

## Rigidity · 4

- [Centering an affine cocycle by its range](../../../tools/range-centered-cocycle.md) — Force a stationary family of bounded affine observables to be constant despite additive translation errors and unbounded variation across the family. *Use when* — An average is rigid but individual observables shift by unknown constants and have no common bound.
- [Deleting comparable high modes without importing zeros](../../../tools/spectral-group-deletion.md) — Eliminate a whole cluster of diverging eigenvalues while preserving a hypothetical shortage of zeros in bounded disks. *Use when* — A sparse polynomial has complex coefficients in a real differential eigenbasis and upper frequencies may almost coincide after rescaling.
- [Packing branch directions at common height](../../../tools/parallel-exits.md) — Bound branching on a periodic flat half-plane through angle-independent separation in a limiting plane. *Use when* — Directions can coalesce in angle but parallel flats have bounded width.
- [Three-point obstruction to a common distance law](../../../tools/three-point-level.md) — Exclude an atomless or atomic random center with prescribed constant distances along an open edge. *Use when* — Almost-sure distance equalities are known separately for each target and the common metric may be truncated.

## Counting · 4

- [A cycle fugacity in the row exposure bound](../../../tools/cycle-entropy.md) — Control permutation entropy and the expected number of cycles in a single inequality. *Use when* — Completing a partially exposed permutation carries an extra cost for each closed component.
- [Exchangeable end blocks cancel completion entropy](../../../tools/two-end-entropy.md) — Charge both ends of a random exposure by one second moment and pay ordinary choice bounds only in the middle. *Use when* — The prefix and suffix have identical marginal laws and the exposed prefix determines the final resource set.
- [Subtract the disconnected odd pair before doubling](../../../tools/parity-subtraction.md) — Remove quadratic growth from the even spectral count by combining twisted and untwisted heat traces. *Use when* — One-step doubling resembles several independent copies and sectors have different spectral thresholds.
- [Two discovery orders evaluate a signed subset sum](../../../tools/discovery-cycle.md) — Represent an alternating matrix of first-hit probabilities as an expected cycle Laplacian after centering. *Use when* — The first variation of an inclusion–exclusion formula contains products of hitting distributions.

## Algebraic methods · 6

- [Clearing orbit denominators before averaging conjugates](../../../tools/cyclotomic-poles.md) — Replace a product of small cyclotomic denominators by an average with cost nearly linear in the largest multiplicity. *Use when* — A modular identity holds at every primitive conjugate and most root orders divide twice the corresponding weights.
- [Closing a long exchange by a common Rayleigh test](../../../tools/long-exchange.md) — Turn quadratic inequalities at nonnegative fields into a single exchange power sum without a prefactor. *Use when* — Many alternative exchanges have unequal weights and a bound by the largest partner loses a factor.
- [Recovering lost precision in a digit recurrence](../../../tools/stride-recovery.md) — Compute residues after a digit-dependent power of a prime has been removed, with a fixed precision budget. *Use when* — A stride update divides one matrix entry by a prime power but a second row and unit samples survive.
- [Recovering multiplicities from conjugacy-averaged probes](../../../tools/block-trace-recovery.md) — Turn compressed central trace data into lower bounds on the rank of a noncentral projection. *Use when* — Individual directions do not transform equivariantly but conjugacy averages can be measured.
- [Separate copies before coefficient extraction](../../../tools/missing-site-capacity.md) — Lower-bound the coefficient for an exact partition by weighted one-site capacity estimates. *Use when* — Independent fixed-size subset laws are Lorentzian and a different group must be allowed to miss each site.
- [Sliding the starting point of a flow onto a slice](../../../tools/sliding-jet.md) — Turn directional vanishing on a component into a lower bound on isolated intersection length. *Use when* — A transverse slice destroys the flow used in a multiplicity estimate.
