# Mathematics tools from the December 2026 reports

**Editorial prompt in the spirit of Terence Tao (my reconstruction).** Index the inference. Find its weakest usable inputs, its conclusion and the example that breaks an overstatement. A paper catalogue hides common proofs, keyword matching conflates different hypotheses, and a subject index hides applications elsewhere. Record provenance and independent checks separately.

The Clay target is coherent. For a gap application, ask which bounds survive increasing volume and removing the cutoff in physical units, on which observables, and what establishes a nontrivial limiting theory. A finite model can disprove a proposed intermediate implication without settling that target.

This ledger covers the daily scans from December 1–22 and the methods report with its check. Dates below refer to report dates. Source status and reported checks are separate. A pointer to a local derivation identifies the report as the source of that lemma, without attributing it to an upstream paper.

## How to use this ledger

Browse by operation for inputs, conclusions and source status. Here each **Written** row links to one tool. **Merged** rows record repeat treatments, companion arguments and checks incorporated into the linked tools. **Left out** rows include named leads that received only a screen, textbook ingredients and items without an identifiable method source. Repeated exclusions are counted at first occurrence. The totals count decisions. One paper may teach several tools.

The status describes what the cited source establishes for the stated method. A local calculation or illustration may be narrower than the paper. The checked field describes the reports’ verification. Read “none” as no separate check recorded. A reported Lean result covers only the indicated statements. No kernel run was made for this catalogue.

Plain L references are line numbers in the linked report. For the methods report, M references are manuscript files and T references are abridged accounts. C references in that section point into the check. In the daily scans C numbers can instead identify research notes.

## Scope of the searches

Search ranges and feed suffixes by themselves do not teach a tool. The records mentioned only there are outside the counts. The daily source lists retain the raw inventory.

- [December 18](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L45-L55) covers arXiv 2612.27232–2612.29450. The [December 19 manifest](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L487-L516) also lists 258 Hexagon records.
- [December 20](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L525-L565) lists 317 Hexagon records.
- [December 21](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L492-L514) covers arXiv 2612.29451–2612.31363 and lists 310 Hexagon records.
- [December 22](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L565-L584) covers arXiv 2612.31364–2612.35528 and lists 227 Hexagon records.

## [December 1](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-01-luna.md)

- **Written** · 2026-12-01 · [Hartman–Watson dilution with a partition function tilt](../tools/villain-dilution.md) — Bound a circle Wilson loop by averaging a constant-coupling Villain loop over independent frozen faces. · 2611.38488 §2.2, Thm 2.5 and App E, L23–27
- **Written** · 2026-12-01 · [Min-cut normalization inside free holes](../tools/free-face-cut.md) — Charge a loss of spanning area to interfaces of holes and their intersection with one fixed surface. · 2611.38488 §5.2 Lemmas 5.2–5.3, L23–27
- **Left out** · 2026-12-01 · 2611.38886 · Numerical planar cumulant fit only. No specified closure order or error law in the scan.
- **Left out** · 2026-12-01 · 2611.39351 · Convex foliation screen only. No oscillatory construction taught.
- **Left out** · 2026-12-01 · 2611.39358 · Convex foliation comparison screen only. No specialized index inequality given.
- **Left out** · 2026-12-01 · 2611.41820 · Lean refactoring software, no mathematical inference taught.

## [December 2](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-02-luna.md)

- **Written** · 2026-12-02 · [Exact center sum on a planar base](../tools/center-sign-sum.md) — Integrate shared signs to obtain independent conditional fluxes and a loop bound. · 2612.00849 §IV.2 (35)–(40), L26–31
- **Written** · 2026-12-02 · [Quadratic extraction by sharing site energy](../tools/local-action-reserve.md) — Extract a global Gaussian factor with local nonnegative remainders even on large fields. · 2612.00849 §IV.1 Lemmas 1–2, L26–31
- **Merged** · 2026-12-02 · 2611.38488 · See Dec 1 [tilted dilution](../tools/villain-dilution.md) and [min-cut bounds](../tools/free-face-cut.md).
- **Left out** · 2026-12-02 · 2612.00263 · Conical sheet dyadic lower bound mentioned only. No topological invariant or scale rule taught.
- **Left out** · 2026-12-02 · 2612.00524 · Nonuniform Berry–Esseen screen. Chaining alone is standard.
- **Left out** · 2026-12-02 · 2612.01398 · Weyl measure integrability named only, no construction described.
- **Left out** · 2026-12-02 · 2612.00046 · Expository discussion of formulation.
- **Left out** · 2026-12-02 · 2612.00665 · Fink divisor identities named only.
- **Left out** · 2026-12-02 · 2612.00727 · String and height identity, no proof move specified.
- **Left out** · 2026-12-02 · 2612.01921 · K-semistability subject only.
- **Left out** · 2026-12-02 · 2612.00117 · Motzkin chain estimate named only. Perron–Frobenius alone is standard.
- **Left out** · 2026-12-02 · 2612.00414 · Wigner crystallization screen, interval arithmetic alone is standard.

## [December 3](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-03-luna.md)

- **Written** · 2026-12-03 · [Lee–Yang displacement in double covers](../tools/double-cover-zero.md) — Bound the first imaginary-field zero uniformly down a tower of double covers. · 2612.02542 Thm A and §4, L15–20
- **Written** · 2026-12-03 · [Boundary gap by resistance diameter and complementary cuts](../tools/boundary-resistance.md) — Bracket the gap of a trace energy using point and cut resistances. · 2612.02731 (1.2), Thm 6.9 and Prop 6.12, L19–21
- **Written** · 2026-12-03 · [Corner saturation of the divergence inf-sup constant](../tools/polygon-inf-sup.md) — Compute an exact stability constant from the opening of a regular polygon. · 2612.03840 Thm 1.1 and §§2–6, L19–23
- **Left out** · 2026-12-03 · 2612.02707 · Topological refinements listed without their calculation.
- **Left out** · 2026-12-03 · 2612.03968 · Numerical model search, no mathematical certificate or specific reusable algorithm given.
- **Left out** · 2026-12-03 · Unnamed flow mixing, fractal interpolation and geometry items · No identifiable source.

## [December 4](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-04-luna.md)

- **Written** · 2026-12-04 · [Replica-exchange gap recursion](../tools/tempering-recursion.md) — Propagate a hot-chain gap using three partition values per temperature step. · 2612.04551 §2.1 and Thm 2.2, L20–23
- **Written** · 2026-12-04 · [Anisotropic collision coercivity modulo conserved directions](../tools/projected-collisions.md) — Bound a pairwise transverse dissipation below by weighted distance from affine velocities. · 2612.05077 Def 5.7 and Prop 5.8, L23–25
- **Written** · 2026-12-04 · [Two-sided profile barriers for Morse index](../tools/barrier-inertia.md) — Match a negative trial space to an upper count from trace data. · 2612.04434 §3 and Apps B–J, L26–29
- **Left out** · 2026-12-04 · 2612.06189 · Character tensor contraction is standard. The proposed RG error control and Fisher-zero test are a roadmap.
- **Left out** · 2026-12-04 · 2612.04424 · Kirby invariants, no particular linking-matrix identity explained.
- **Left out** · 2026-12-04 · 2612.06131 · Stabilizer code instance only.
- **Left out** · 2026-12-04 · 2612.05976 · Bergman block construction mentioned without its data.
- **Left out** · 2026-12-04 · 2612.05160 · Amplitude complexity result named without a proof technique.

## [December 5](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-05-luna.md)

- **Written** · 2026-12-05 · [Dual spectral envelopes with uncertain correlators](../tools/spectral-envelope.md) — Bound a smeared spectral integral by a pointwise kernel certificate. · 2612.04614 §§II.1–II.3, L17–21
- **Merged** · 2026-12-05 · 2612.04551 · [Replica-exchange recursion](../tools/tempering-recursion.md), same chain.
- **Merged** · 2026-12-05 · 2612.04434 · [Profile barriers](../tools/barrier-inertia.md), same analytic caveat.
- **Left out** · 2026-12-05 · 2612.04766 · Hawkes simulation screen, no encoding specified.

## [December 6](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-06-luna.md)

No new item. The four-manifold papers from the Dec 5–6 screens are filed under [Methods and check](#methods-and-check).

## [December 7](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-07-luna.md)

- **Written** · 2026-12-07 · [Coarse-grid contraction for BV noise](../tools/ulam-recursion.md) — Certify continuous mixing and fine-grid stationary error from a single coarse discretization. · 2612.06793 Thms C–D, §§4–5, L27–35
- **Written** · 2026-12-07 · [Random-order sampling from pinned point-to-set information](../tools/pinned-information.md) — Turn conditional boundary-information decay into a per-site relative entropy guarantee. · 2612.06473 (1.4) and Prop 1.1, L36–42
- **Written** · 2026-12-07 · [Conditional flow reweighting for coarse actions](../tools/flow-work.md) — Estimate an unnormalized coarse density using conditional transports and invariant updates. · 2612.06428 §§2–4, L43–49
- **Left out** · 2026-12-07 · 2612.06534 · Gaussian channel formalization mentioned without a new bound.
- **Left out** · 2026-12-07 · 2612.07905 · Variational residual estimate is standard, estimated numerically.
- **Left out** · 2026-12-07 · Two-colour closed walk KP · Prior context at 7/10, price fails by 4/5. Exact construction absent from supplied files.
- **Left out** · 2026-12-07 · Signed first harmonic · Growth five kills the beta-one sum. Prior source only.
- **Left out** · 2026-12-07 · Two-colour decimation · Uniform stage-one estimate failed at beta one. Prior source only.
- **Left out** · 2026-12-07 · Scalar per-face completion · Beta-one price failed. No dependence theorem supplied.
- **Left out** · 2026-12-07 · Neutral spectator · Stiffness alone misses excited singlets. No spectator law given in this scan.

## [December 8](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-08-luna.md)

- **Written** · 2026-12-08 · [Zero Fourier mode of a blocked difference](../tools/fourier-truncation.md) — Compare two orders of blocking and eliminating a difference coordinate. · 2612.09847 §§3–6, L15–17
- **Written** · 2026-12-08 · [Volume growth and same-ball Poincaré from kernel Li–Yau](../tools/li-yau-volume.md) — Convert a pointwise logarithmic heat estimate into metric volume and oscillation bounds. · 2612.09973 Assumption 1.1 and Thm A, L17–19
- **Written** · 2026-12-08 · [Laplace transforms by deleting the outside path](../tools/probe-deletion.md) — Encode a random collision threshold by a bordered partition sum. · 2612.09921 §2.4 Prop 2.8, L19–21
- **Written** · 2026-12-08 · [Uniform mode subtraction by a row-sum defect](../tools/uniform-mode.md) — Extract a shape-dependent macroscopic term from a nonlocal energy with a uniform error. · 2612.10503 Prop 2.3, L21–23
- **Merged** · 2026-12-08 · 2612.11652 · Finite intervals with an analytic bridge, repeated Dec 18. See [closed cover](../tools/bernstein-cover.md). The deformation itself is only named.

## [December 9](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-09-luna.md)

- **Written** · 2026-12-09 · [Loop parity inside a random enclosing interface](../tools/enclosing-parity.md) — Recover boundary influence exponents from a whole-plane nesting law. · 2612.12312 Thm 1.1 and §2, L23–27
- **Written** · 2026-12-09 · [Two-ended reveal for legal transpositions](../tools/dyck-reveal.md) — Control mixing on a constrained path space via the entropy of completions. · 2612.13484 Thm 1.1 and §§3–4, L25–29
- **Left out** · 2026-12-09 · Unnamed Lean and black-hole gluing extras · No identifiable individual method sources.

## [December 10](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-10-luna.md)

- **Written** · 2026-12-10 · [Complete entropy contraction from a finite-index gap](../tools/index-entropy.md) — Turn an amplified bimodule gap into a relative entropy rate with logarithmic index loss. · 2612.15001 Thm 3.5, L19–26
- **Left out** · 2026-12-10 · 2612.14556 · Numerical generalized eigenvalue spectroscopy, standard extraction.
- **Left out** · 2026-12-10 · Unnamed magnetic dynamics · Standard locality bounds, source unspecified.

## [December 11](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-11-luna.md)

- **Written** · 2026-12-11 · [Squared influence in two-component ratio coordinates](../tools/ratio-contraction.md) — Beat self-avoiding path growth by contracting squared block derivatives. · 2612.15911 §§3–5 Lemma 3, L19–23
- **Merged** · 2026-12-11 · 2612.15001 · See Dec 10 [finite-index entropy bound](../tools/index-entropy.md).
- **Left out** · 2026-12-11 · 2612.16067 · Carpet Poincaré screen, multiscale minimizing flows only named. Repeated Dec 12.
- **Left out** · 2026-12-11 · 2612.15863 · Quantum Peierls and Schrieffer–Wolff mentioned without a new move. Repeated Dec 12.
- **Left out** · 2026-12-11 · 2612.15600 · Dimensional regularization screen only.
- **Left out** · 2026-12-11 · 2612.15842 · North-East model uses the gap as an assumption, no new gap test described.
- **Left out** · 2026-12-11 · 2612.16988 · Research workflow, no mathematical lemma.

## [December 12](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-12-luna.md)

The repeated carpet and quantum Peierls screens appear under December 11.

- **Merged** · 2026-12-12 · 2612.15911 · Same [ratio and Bernstein argument](../tools/ratio-contraction.md) as Dec 11.

## [December 13](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-13-luna.md)

The twelve manuscripts, including the wire cost inequality, appear under [Methods and check](#methods-and-check).

## [December 14](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-14-luna.md)

- **Written** · 2026-12-14 · [Threshold-preserving deletion with probability recovery](../tools/safe-deletion.md) — Track the exact loss of a lower-tail event while stripping weighted Bernoulli variables. · 2612.17934 Lemma 2.3 and Thm 1.1, L13–16

## [December 15](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-15-luna.md)

The four added manuscripts are included under [Methods and check](#methods-and-check).

- **Written** · 2026-12-15 · [Finite-level detection by character orders](../tools/sheet-characters.md) — Replace a common finite detection level by a divisibility test on all occurring characters. · 2612.22835 §2.4 Lemma 2.14, L19–22

## [December 16](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-16-luna.md)

- **Written** · 2026-12-16 · [Local stress replacement for rotation invariance](../tools/ward-stress.md) — Deduce Euclidean invariance of a planar scalar law from integration by parts and reflection positivity. · 2612.26637 Thm 1 and Prop 6, L17–23
- **Written** · 2026-12-16 · [Six-state curvature blocks for transpositions](../tools/overlap-triples.md) — Lower-bound entropic Ricci curvature by grouping noncommuting exchanges. · 2612.25400 §§3–4 Thm 4.1, L23–26
- **Left out** · 2026-12-16 · 2612.25339 · Fixed point renorming named only.
- **Left out** · 2026-12-16 · 2612.26293 · Curve shortening entropy proof mentioned without a specific inequality.
- **Left out** · 2026-12-16 · 2612.27180 · Quasisymmetry formalization named only.
- **Left out** · 2026-12-16 · Alpöge formalization repository · Prior statements, no separate method described.

## [December 17](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-17-luna.md)

- **Written** · 2026-12-17 · [Complete contractivity by modulus extension](../tools/logmodular-amplification.md) — Promote a scalar representation norm bound to every matrix size. · 2612.25506 §§2–4 and main theorem, L15–19
- **Left out** · 2026-12-17 · 2612.26711 · Unchecked dynamics announcement. Entropy and pseudo-orbits named without an identifiable new lemma.
- **Left out** · 2026-12-17 · Sussman–Alpoge abstract hard-core KP, Mayer and tree bounds · Standard expansion machinery, activity summability remains separate.
- **Left out** · 2026-12-17 · BKAR forest interpolation · Standard expansion formula cited as prior work.
- **Left out** · 2026-12-17 · Weak scalar cumulant estimates · Prior massive scalar model only. No gauge quotient estimate supplied.
- **Left out** · 2026-12-17 · One-link Dobrushin · Standard contraction criterion, no improved constant derived.
- **Left out** · 2026-12-17 · Lee–Yang theorem · Classical prior. Specialized double covers and rotor contractions have their own entries.
- **Left out** · 2026-12-17 · Loop bootstrap · Prior context only. No new finite certificate described.

## [December 18](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md)

The numbered discussions in this and subsequent scans include derivations by the scan author. Entries link to the relevant lines as well as any upstream paper.

- **Written** · 2026-12-18 · [Partition information lost in a current histogram](../tools/histogram-normalization.md) — Test whether blocked-loop fits can identify a partition defect. · 2612.28122 Tsuneo Suzuki, sections 8–9, especially (8.4)–(8.5) L59–61
- **Written** · 2026-12-18 · [Ordered factorization for conditional mutual information](../tools/ordered-gibbs.md) — Bound residual quantum information across the entire separating buffer at any temperature. · 2612.29166v1 Hideaki Nishikawa, Theorem 1 and (7)–(12) L90–103
- **Written** · 2026-12-18 · [Double Taylor cancellation under a product reference](../tools/branch-remainder.md) — Charge a mixed interaction to a product of variances even when the original experiment is tilted. · Gavin McCracken, 18 December tree release, README L97–125, 238–259 L105–109
- **Written** · 2026-12-18 · [Product of child evidence with the true prior](../tools/child-posterior.md) — Bound a signed merger by the error remaining after all child predictions. · L111–150
- **Written** · 2026-12-18 · [Signed tag extension of the birth-death gradient](../tools/signed-tag.md) — Turn a signed convolution margin into exponential spatial covariance decay. · 2612.28431v1 Chan Yoon Jun, Theorems 1.1–1.2, section 2.3 and (2.13)–(2.14) L153–164
- **Written** · 2026-12-18 · [Intersection penalty for projection gradients](../tools/projection-extension.md) — Remove nongradient zero modes while keeping a sparse intertwining operator. · L165–181
- **Written** · 2026-12-18 · [Directional score bound for latent resampling](../tools/latent-response.md) — Bound resampling variance by the response in directions seen by the observable. · 2612.29319v1 Syamantak Kumar, Purnamrita Sarkar, Kevin Tian and Yusong Zhu, Proposition 3, (13)–(14), (20)–(21) L184–222
- **Written** · 2026-12-18 · [Common convex-order minorant from shared diffusion](../tools/common-gaussian.md) — Find one law dominated by several centered inputs with an additive Gaussian entropy budget. · 2612.29273v1 Thomas A. Courtade, Theorem 1, Corollary 2 and Lemma 6 L226–238
- **Written** · 2026-12-18 · [Polynomial compression of matrix moments](../tools/moment-compression.md) — Replace an even Schatten moment by a deterministic compression norm. · 2612.28522v1 Rafał Meller, Theorem 1.1 and section 4, especially Lemma 4.2 and (19) L240–246
- **Written** · 2026-12-18 · [Shared predictor through deletion and contraction](../tools/free-predictor.md) — Keep between-sector variance in a down-up gap estimate. · 2612.28979v1 Heng Guo and Giorgos Mousa, Theorem 1.1, section 4 and (4.12)–(4.13) L248–254
- **Written** · 2026-12-18 · [Smoothed level counts below a two-particle threshold](../tools/threshold-doubling.md) — Control multiplicity through repeated width doubling without sharp spectral projections. · 2612.28882v1 Jianping Jiang and Frederik Ravn Klausen, Theorem 1.1, Proposition 4.2 and (31)–(36) L256–263
- **Written** · 2026-12-18 · [Simultaneously maximal transcript prefixes](../tools/prefix-coupling.md) — Couple two transcripts so every first-disagreement probability matches the corresponding total variation. · 2612.28000v1 Jonathan Scarlett, Theorem 1 and Lemmas 2–3 L265–273
- **Written** · 2026-12-18 · [Cluster swaps with identical Gaussian risk curves](../tools/mmse-nonuniqueness.md) — Separate the injective and noninjective regimes of scalar Gaussian MMSE. · 2612.27963v1 Jose Antonio Lara Benitez, Theorems 1–2 and sections 1.4, 2–3 L275–281
- **Written** · 2026-12-18 · [Envelope freezing with a logarithmic gain](../tools/log-freeze.md) — Replace superlinear growth by a linear potential and a smaller additive forcing. · 2612.28706v1 Kévin Le Balc’h, Theorem 1.1 and (1.5)–(1.6) L283–289
- **Written** · 2026-12-18 · [Freund–Vera sign test with exact fallback](../tools/sdp-margin.md) — Separate well-posed feasibility decisions from weak infeasibility. · 2612.27844 Tianyun Tang and Lek-Heng Lim, sections 1–2, especially (4) L291–301
- **Written** · 2026-12-18 · [Hall slack for surviving capped monomials](../tools/hall-coefficient.md) — Force a nonzero coefficient under column capacities despite signs. · 2612.29378v1 Hehui Wu and Ningyuan Yang, Theorems 1.2 and 2.4 L303–308
- **Written** · 2026-12-18 · [Two-site obstruction to all-field thinning](../tools/thinning-obstruction.md) — Reject a uniform thinning-gap claim using a pinned two-variable polynomial. · Hexagon 2612.03701v1 Eren Ercan, Theorem 20.1 L310–331
- **Written** · 2026-12-18 · [First target decomposition with a free complement](../tools/first-cluster.md) — Avoid a rare-event denominator when bounding disturbance from previously explored clusters. · Hexagon 2612.03932v1 K. Hübner, Theorem 1 and section 2.2, (8)–(9) L333–344
- **Written** · 2026-12-18 · [Grothendieck reduction of vector prediction errors](../tools/event-factorization.md) — Bound a vector covariance or smooth density error by scalar event discrepancies. · Hexagon 2612.03839v1 Alexandr Martinevski, Theorem 3.1 and (3) L346–400
- **Written** · 2026-12-18 · [Random polynomial half-space test on the sphere](../tools/binary-sphere.md) — Recover squared density error from one averaged binary question with a controlled tail. · L402–437
- **Written** · 2026-12-18 · [Closed Bernstein cover with alternative witnesses](../tools/bernstein-cover.md) — Prove a continuum inequality from an exact finite tree with a different lower witness on each leaf. · 2612.29420v1 Ting-Chun Huang, Theorem 1.1(a), sections 8.6 and 15 L441–451 and 2612.27837v1 Chaitanya Chhabra and Srinjoy Som, sections 1 and 7
- **Written** · 2026-12-18 · [Reverse entropy of a martingale allocation](../tools/allocation-gap.md) — Turn a dual objective gap into an exact divergence on the full conditional law. · Hexagon 2612.03692v1 Ercan, Theorem 6.8, (6.15)–(6.19) L77
- **Merged** · 2026-12-18 · 2612.27837 · Compiled knot-search control in [Bernstein cover](../tools/bernstein-cover.md).
- **Merged** · 2026-12-18 · Sernau abc (6b1a33c1) · Repeat strategy, see M20 [planted position](../tools/planted-slot.md). No kernel replay.
- **Left out** · 2026-12-18 · Conditional lattice gap Lean project (a2470d14) · Uniform decay assumed.
- **Left out** · 2026-12-18 · Constructive QFT (e0181d4f) · Program goals only.
- **Left out** · 2026-12-18 · Fourier entropy (ba71bff9) · Certificate listed without a specific inference.
- **Left out** · 2026-12-18 · Combinatorics bundle (239b5878) · Repository notice only.
- **Left out** · 2026-12-18 · Conditional arithmetic (834c1706) · Bound named only.
- **Left out** · 2026-12-18 · Posterior estimator comparison · Standard conditional exchangeability and union bound, doubled radius and failure probability only.
- **Left out** · 2026-12-18 · 2612.26184 L55 · Older spacetime splitting cross-list. Title only.
- **Left out** · 2026-12-18 · 2612.28592 L61 · Theta Hamiltonian correction cited without the correction formula or tail estimate.
- **Left out** · 2026-12-18 · 2612.28672 L61 · Truncated one-cube calculation only. Omitted states can dominate a thermal trace.
- **Left out** · 2026-12-18 · 2612.29381 L61 · Variational state screen. An accurate bottom energy leaves the thermal tail uncontrolled.
- **Left out** · 2026-12-18 · 2612.29425 L61 · Mixed basis mentioned without a map or error estimate.
- **Left out** · 2026-12-18 · Hexagon 2612.03647v1 L75 · Random environment title and disclosure only.
- **Left out** · 2026-12-18 · Hexagon 2612.03700v1 L76 · Schatten quotient topic only.
- **Left out** · 2026-12-18 · Hexagon 2612.03800v2 L76 · Step-two multiplier topic only.
- **Left out** · 2026-12-18 · Hexagon 2612.03811v1 L76 · Complex Gaussian dilation named without a specific inequality.
- **Left out** · 2026-12-18 · Hexagon 2612.03860v1 L76 · Symmetric Gaussian perimeter title screen only.
- **Left out** · 2026-12-18 · Hexagon 2612.03688v1 L77 · Bass family survey mention only. The entropy identity is filed under 03692.
- **Left out** · 2026-12-18 · Hexagon 2612.03689v1 L77 · Marginal-curve family screen without a separate inference.
- **Left out** · 2026-12-18 · Hexagon 2612.03704v1 L77 · Family screen only, no identification criterion supplied.
- **Left out** · 2026-12-18 · Hexagon 2612.03697v1 L78 · Semidefinite lifts named only.
- **Left out** · 2026-12-18 · Hexagon 2612.03916v1 L78 · Characteristic function metric named only.
- **Left out** · 2026-12-18 · Hexagon 2612.03989v1 L78 · Unordered occupations title only.
- **Left out** · 2026-12-18 · Hexagon 2612.03896v1 L79 · Fluid nonuniqueness title only.
- **Left out** · 2026-12-18 · Hexagon 2612.03922v2 L79 · Adapted metric existence screen, no construction described.
- **Left out** · 2026-12-18 · Hexagon 2612.03994v1 L79 · Transverse multipliers named without a counting argument.
- **Left out** · 2026-12-18 · Hexagon 2612.03661v2 L80 · Passive quantum memory topic only.
- **Left out** · 2026-12-18 · Hexagon 2612.03984v1 L80 · Gibbs square-root conjugation named without a support bound.
- **Left out** · 2026-12-18 · Hexagon 2612.03992v1 L80 · Reversible fermionic dissipation topic only.
- **Left out** · 2026-12-18 · Hexagon 2612.03864v1 L81 · Network transcript inequality named without its statement.
- **Left out** · 2026-12-18 · Hexagon 2612.03900v1 L81 · Candidate Bernoulli tail bound named only.
- **Left out** · 2026-12-18 · Hexagon 2612.03982v1 L82 · Quantum sampler locality caution, no separate result developed.
- **Left out** · 2026-12-18 · Hexagon 2612.03987v1 L82 · Quantum sampler locality caution, no separate result developed.
- **Left out** · 2026-12-18 · Hexagon 2612.03988v1 L82 · Local stationarity group screen only.
- **Left out** · 2026-12-18 · Hexagon 2612.03990v1 L82 · Local noise decomposition warning only.
- **Left out** · 2026-12-18 · 2612.27641 L84 · Cheng–Yau disclosure only.
- **Left out** · 2026-12-18 · 2612.27914 L84 · Polynomial Bernstein disclosure only.
- **Left out** · 2026-12-18 · 2612.29287 L84 · Preliminary Coleman–Oort notice awaiting checks. No method described.
- **Left out** · 2026-12-18 · 2612.27521 L84 · Selection networks formal artifact notice.
- **Left out** · 2026-12-18 · 2612.28929 L84 · One-dimensional dynamics formal artifact notice.

## [December 19](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md)

- **Written** · 2026-12-19 · [Bounded covariance excess on a three-slab bridge](../tools/three-slab-excess.md) — Convert small average conditional covariance excess and a pressure bound into a forbidden interval of transfer eigenvalues. · Nazeeh Abdul-Hadi, three slabs, definitions and main theorem the projection argument displacement argument L51–83
- **Written** · 2026-12-19 · [Binary returns for bounded excess](../tools/binary-bridge.md) — Test the exponential rate of additive covariance excess by returning to one event after alternating conditional draws. · L85–108
- **Written** · 2026-12-19 · [Endpoint-normalized moment filter](../tools/moment-filter.md) — Optimize a polynomial that preserves an endpoint while suppressing a measured spectral distribution. · Abdul-Hadi, paired observations L109–128 L449–455
- **Written** · 2026-12-19 · [Logarithmic curvature of off-diagonal heat flow](../tools/measured-heat.md) — Bound logarithmic derivatives even when spectral coefficients change sign. · Abdul-Hadi, measured heat, main inequality and deficit cycle estimate The mesh corollary and scope L129–147
- **Written** · 2026-12-19 · [Finite records for separating slabs](../tools/slab-record.md) — Encode a thick separator at a slowly varying mesh with an explicit bit budget. · Abdul-Hadi, retained records tower and estimate assumptions Separator and quantization arguments L149–158
- **Written** · 2026-12-19 · [Integrated error of restricted conditional draws](../tools/restricted-redraw.md) — Control repeated conditional experiments after deleting rare configurations. · Root 1587 Root 1588 L159–189
- **Written** · 2026-12-19 · [Directional packing of exceptional faces](../tools/rough-balls.md) — Cap rough faces simultaneously in growing lattice balls at a prescribed polynomial error. · Friday snapshot radius and cap L159–176 L188
- **Written** · 2026-12-19 · [One-cut Taylor counts from electric labels](../tools/count-readout.md) — Turn signed expansion counts on one cross-section into a positive measurement. · Hexagon 2612.04491v1 Luka Buttigan, Wilson QCD, §II.C (7)–(8), §III and Theorem 3 GL3 L190–208
- **Written** · 2026-12-19 · [Opposite-cut lower bound on purity loss](../tools/opposite-effects.md) — Use a single inflated joint-event ratio to exclude high purity. · L209–218
- **Written** · 2026-12-19 · [Moment matching with tensor-uniform damping](../tools/tensor-damping.md) — Compare many simultaneous propagators without a factor counting sites. · Hexagon 2612.04500v2 Buttigan, electric propagation, §7, Theorems 9–10 L220–228
- **Written** · 2026-12-19 · [Cochain packing with elimination on saturated faces](../tools/cochain-packing.md) — Certify the first possible order and uniqueness of a signed surface contribution. · Hexagon 2612.04204v1 Toru Tanaka, SU(3) counterexample, Theorems 1.1–1.2, Corollary 1.3 and §§3–6 formal sources L230–246
- **Written** · 2026-12-19 · [Positive polymer expansion by a negative scalar gas](../tools/positive-polymers.md) — Reexpress small signed connected operators as positive terms with scalar coefficients. · Hexagon 2612.04110v1 Dave Goel, Theorem 5.1 and (5.1)–(5.2) L247–259
- **Written** · 2026-12-19 · [Shared auxiliary vertex and lock release](../tools/split-lock.md) — Lower bound an interaction by splitting two bonds to change the dual lattice. · Hexagon 2612.03540v1 Leon Hostetler, §§2.3–2.5 and §3 L261–274
- **Written** · 2026-12-19 · [Ellipsoidal moment minimizer and unit-sphere penalty](../tools/frame-deficit.md) — Separate the cost of a wrong moment tensor from variation of fitted radii. · Hexagon 2612.04487v2 Mahmoud Fakhry, Theorem 1 and (7)–(9) L276–298
- **Written** · 2026-12-19 · [Swap posterior as an odd projection](../tools/pairing-projection.md) — Turn a doubled partition ratio into the squared norm of a bounded predictor. · periodic pairing note E21 C61 C76, (1)–(2) L299–320
- **Written** · 2026-12-19 · [Accumulated relative losses of nested projections](../tools/shell-loss.md) — Convert lower bounds on conditional redraw losses at successive radii into a small initial projection. · C76, (1)–(2) C59 L320–355
- **Written** · 2026-12-19 · [Three-space bound on one predictor return](../tools/thick-redraw.md) — Bound a small projection by the surviving fraction of one larger prediction. · L354–389
- **Written** · 2026-12-19 · [Backward propagation under a covariance budget](../tools/stopped-covariance.md) — Control distant initial posterior correlations from a banded terminal covariance and the tail of integrated susceptibility. · full-sector note C32 C33 C35 C36 L391–416
- **Written** · 2026-12-19 · [Shifted seam with a finite list of unmatched labels](../tools/shifted-cover.md) — Bound shifted pressure without a dimension factor or a divisible spatial side. · Abdul-Hadi, shifted covers, finite theorem Elementary transfer realignment mixed sixth moment Axial thermal bound, main theorem L418–436
- **Written** · 2026-12-19 · [Polynomial separation with unknown positive background](../tools/moment-separation.md) — Decide exact distinguishability of two moment profiles with adversarial contamination. · Hexagon 2612.04169v1 Lin Tao, §1 (1.1) and Theorem 1.1 L438–456
- **Written** · 2026-12-19 · [Matched residual powers in two sublevel volumes](../tools/sublevel-ratio.md) — Bound a partition ratio when common residual powers cancel. · sublevel bounds trajectory file Tonn's IVT note L471
- **Written** · 2026-12-19 · [Exterior fidelity test for relative momentum](../tools/relative-momentum.md) — Derive a log heat trace density bound from an exterior test on momentum differences. · Relative thermal spectrum §§1–2, main theorem L463
- **Written** · 2026-12-19 · [Thermal transition tails from imaginary displacement](../tools/thermal-cone.md) — Convert the width of a positive exponential moment into suppression below a cone. · Circumference §§1 and transitions, thermal cone §1 main bounds L464
- **Written** · 2026-12-19 · [Compact null sampling of a spectral threshold](../tools/null-average.md) — Read a mass edge from optimized energy-density variances with compact sampling. · Null averages §§1–2, main theorem and slit lemma L465
- **Written** · 2026-12-19 · [Derivative-free radial spin-two projection](../tools/radial-spin.md) — Cancel vacuum, scalar and null contributions to isolate a positive spin-two transform. · radial stress §§1–3, algebraic projection lemma L465
- **Written** · 2026-12-19 · [One-sided spectral factor for rare local preparations](../tools/rare-preparation.md) — Convert a rare local transition into a lower density of low-energy states. · Rare cells weighted cells outer cells §§1–2, main theorem L466
- **Written** · 2026-12-19 · [Average alignment of overlapping local frames](../tools/patch-frame.md) — Compare two coordinate frames by averaging ordered paths instead of taking the worst holonomy. · Physical shells §3 frame lemma lines 595–666 of manuscript, scan L467
- **Written** · 2026-12-19 · [Dimension retained by a decreasing Gram chain](../tools/gram-transport.md) — Find many nearly isometric directions on most intervals from a terminal determinant budget. · shell profiles § on loss of dimension, manuscript lines 1474–1566, scan L467
- **Written** · 2026-12-19 · [Slow-subspace veto using first and mixed Haar differences](../tools/annular-quotient.md) — Turn a predicted multiplicity of slow directions into an obstruction test on a single finite marginal. · annular forms §§1–2 and annular test L467
- **Merged** · 2026-12-19 · Hexagon 2612.04109v1 · Companion corner reduction grouped with [positive polymer expansion](../tools/positive-polymers.md). No separate construction given in the scan.
- **Merged** · 2026-12-19 · Axial thermal bound L434 · Density consequence and failure included in [shifted covers](../tools/shifted-cover.md).
- **Merged** · 2026-12-19 · E21, C59, C61 and C76 L305–320 · [Odd projection](../tools/pairing-projection.md) and [shell losses](../tools/shell-loss.md) share the pairing experiment.
- **Merged** · 2026-12-19 · C32, C33, C35 and C36 L393–416 · Combined in [backward propagation](../tools/stopped-covariance.md).
- **Merged** · 2026-12-19 · Circumference L464 · Sharper strip via higher alternating traces in [thermal cone](../tools/thermal-cone.md).
- **Merged** · 2026-12-19 · Rare cells L466 · Earlier preparation bound included in [rare preparation](../tools/rare-preparation.md).
- **Merged** · 2026-12-19 · Weighted cells L466 · Intermediate time-average cost included in [rare preparation](../tools/rare-preparation.md).
- **Left out** · 2026-12-19 · Hexagon 2612.04111v1 · Companion limitations mention only. No independent lemma taught.
- **Left out** · 2026-12-19 · C37 L416 · Orbit conditioning proposal only. No quantitative physical-scale covariance input given.
- **Left out** · 2026-12-19 · Stone 66 L473 · Standard conditional sampling and stationarity only.
- **Left out** · 2026-12-19 · EX02 L473 · An excited vector alone leaves the low-energy support open.
- **Left out** · 2026-12-19 · Sheaf project L473 · Open target statement only.
- **Left out** · 2026-12-19 · Lean Kernel Challenge stage 1 report L475 · Benchmark logistics, no separate mathematical method.
- **Left out** · 2026-12-19 · Competition specification L475 · Standard distinction between checker correctness and evaluating a witness.
- **Left out** · 2026-12-19 · Graph Conjecture 190 update L475 · Withdrawn shortcut and external computation, no certified sign argument.
- **Left out** · 2026-12-19 · Hexagon 2612.03253v1 L484 · Translated 1900 textbook, no new method extracted.

## [December 20](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md)

- **Written** · 2026-12-20 · [Entropy factorization through outside marginals](../tools/overlap-entropy.md) — Control the entropy cost of two overlapping updates from the density ratio of their disjoint ends. · Hexagon 2612.04548v1 Dave Goel, §§1.2–2.3, especially Lemma 2.1 and Proposition 2.2 L43–52
- **Written** · 2026-12-20 · [Overlap of two separator likelihood operators](../tools/separator-overlap.md) — Bound mutual information by the overlap of directions detectable on both sides of a separator. · L53–83 L381–390
- **Written** · 2026-12-20 · [Two-prefix Hellinger comparison by triangular divergence](../tools/prefix-hellinger.md) — Charge a global affinity deficit to bounded local comparisons averaged only over actual prefixes. · one-sided chain inequality, Wu's notes after Jayram, Theorem 1 Lemma F.2 L84–126
- **Written** · 2026-12-20 · [Resolvent mixture for the Bessel log score](../tools/bessel-score.md) — Represent a coupling derivative by a positive mixture of heat differences. · C164 §3 C167 §§1–3 Outline GL3 L127–149
- **Written** · 2026-12-20 · [Capped label score with integrated tail price](../tools/score-cap.md) — Replace an infinite signed score by finitely many marginal tail probabilities. · C164 §§3, 5 L149–183
- **Written** · 2026-12-20 · [Local squares with a face-incidence threshold](../tools/face-square.md) — Lift local spectral inequalities while accounting for repeated diagonal terms. · Bo Chen, §§1–6 §3 finite certificate L184–197
- **Written** · 2026-12-20 · [Chord response after averaging the other inputs](../tools/averaged-chord.md) — Improve a Lipschitz contraction using random field variance before maximization. · Zonglin Di, with Codex, §§1, 9 The split L198–211
- **Written** · 2026-12-20 · [One ball variable along a derivative walk](../tools/one-ball.md) — Iterate a color-update derivative using a conditional mean square at every step after the first. · Jinbo Zhang, §§3–4 and Appendix A table L212–223
- **Written** · 2026-12-20 · [Clipped covariant trials and one-step persistence](../tools/covariant-step.md) — Turn a noisy covariant vector with small increments into a lower bound on long correlations. · Zhang's perimeter manuscript Frame estimate Chen's Supplement E The last step L224–233
- **Written** · 2026-12-20 · [Exchange sign under a shared Gaussian tilt](../tools/partner-sign.md) — Bound a signed quenched log moment using an auxiliary field correlation. · Hexagon 2612.04728v1 Chan Tin Ping, Lemma 1, §§3.1–3.3 L234–254
- **Written** · 2026-12-20 · [Shared Gaussian gradient budget for many odd coordinates](../tools/odd-budget.md) — Suppress the mean selected label by counting independent sign symmetries. · Hexagon 2612.04747v1 Yan Ru Pei, Lemma 4 L255–268
- **Written** · 2026-12-20 · [Minimum-cost color merger for multislice entropy](../tools/color-merger.md) — Compute the sharp swap entropy constant by minimizing over partitions of colors. · Hexagon 2612.04627v1 Siyuan Li, Theorem 1 and Lemma 2 L269–279
- **Written** · 2026-12-20 · [Information retained by a hidden matching](../tools/shuffle-information.md) — Bound mutual information using binary swap information plus a ceiling on likelihood variance. · Hexagon 2612.04627v1 Siyuan Li, Theorem 1 and Lemma 2 L280–307
- **Written** · 2026-12-20 · [Sharp path weights for swap entropy](../tools/adjacent-entropy.md) — Localize permutation entropy to neighboring swaps with exact position costs. · Hexagon 2612.04649v1 Siyuan Li, Theorems 1 and 3, Lemma 6 L308–317
- **Written** · 2026-12-20 · [Fresh-edge accounting for two arms inside a restriction](../tools/restricted-arms.md) — Control distinct clusters reaching a boundary even when they reconnect outside. · Hexagon 2612.04749v1 Yan Ru Pei, Theorem 1.6, Lemma 3.1 and §4 L318–329
- **Written** · 2026-12-20 · [Slit reflection for minimax recovery of an isolated atom](../tools/slit-atom.md) — Determine how well noisy power moments resolve mass at a known isolated point. · Hexagon 2612.04572v1 Lin Tao, Theorem 1, §§2–5 L330–343
- **Written** · 2026-12-20 · [Goal-pinned simulation of a proof checker](../tools/pinned-checker.md) — Separate an independently specified theorem from the evidence offered by a proof generator. · Hexagon 2612.04538v1 Josef Urban, §§3–5, especially Fig. 3 implementation 550 field intervals in Chen §6 L344–351
- **Written** · 2026-12-20 · [Symmetric-power conditioning of a Gaussian permanent](../tools/gaussian-permanent.md) — Compute a conditional permanent variance using a complete homogeneous symmetric polynomial. · Hexagon 2612.04775v1 Tom He, §2.1, (6)–(7) L352–355
- **Written** · 2026-12-20 · [Cycle trace for a shuffled likelihood](../tools/matching-cycles.md) — Price the residual information after forgetting a random matching. · 2311.05874 Paslev and Huleihel, Lemma 1, (67)–(73) L356–372
- **Written** · 2026-12-20 · [Rank-sensitive polynomial annihilator](../tools/kernel-polynomial.md) — Build continuous covariant kernel vectors without selecting eigenbases across rank drops. · Hexagon 2612.04596v1 Luka Buttigan, Theorem 4, (4.2)–(4.4) L373–390
- **Written** · 2026-12-20 · [Complementary cyclic valuations](../tools/inverse-valuation.md) — Bound one discrepancy by pairing opposite character residues. · Hexagon 2612.04600v1 Shutao Bi, §1, Theorem 1.2 L392–399
- **Written** · 2026-12-20 · [Invariant rank bound by a normalized quadratic lift](../tools/invariant-rank.md) — Bound the first eigenvalue beyond the character count using only the invariant gap. · C170 §§1–2 C171 §§1–3 L400–426
- **Written** · 2026-12-20 · [Complex deformation of a single Gaussian chaos](../tools/chaos-square.md) — Compare absolute and truncated second moments of one pure chaos with a Gaussian. · Hexagon 2612.04540v1 Alin Galatan, Theorem 1.2 and Lemma 2.2 L427–445
- **Written** · 2026-12-20 · [Finite-difference mixture invisible to short probes](../tools/hidden-moment.md) — Construct positive laws identical on every small set of sites but with different global dependence. · Hexagon 2612.04549v1 Dave Goel, §2.2 and §3, especially (4) L446–461
- **Written** · 2026-12-20 · [Two-shell return from a limiting decay rate](../tools/two-shell-return.md) — Transfer a known limiting exponential rate to lattice distances beyond compact-scale convergence. · Goel's massive Ising preprint The two shells L522
- **Merged** · 2026-12-20 · Chen Supplement E L230 · Clipping version in [covariant step](../tools/covariant-step.md).
- **Merged** · 2026-12-20 · 2311.05874 Lemma 1 · Cycle decomposition in [matching cycles](../tools/matching-cycles.md).
- **Merged** · 2026-12-20 · Wu after Jayram and Lemma F.2 L86 · Earlier one-sided constants subsumed by [two-prefix comparison](../tools/prefix-hellinger.md).
- **Merged** · 2026-12-20 · Sussman–Alpöge GL3, GL8 L129,476 · Normalizations used in [marked scores](../tools/bessel-score.md) and [separator overlap](../tools/separator-overlap.md).
- **Left out** · 2026-12-20 · CA-III §10.7(b) L476 · Standard spectral implication assumes the gap. Density E exp(−E) has only inverse-square decay.
- **Left out** · 2026-12-20 · Erdős 361 L519 · Date check only.
- **Left out** · 2026-12-20 · Single-phase bridge L520 · Assumes the input seed, no new construction described.
- **Left out** · 2026-12-20 · PC-141 D12 L521 · Perturbative finite-part mention only.
- **Left out** · 2026-12-20 · WR-039T L521 · Report could see only a description with prescribed spectral edge.
- **Left out** · 2026-12-20 · C168 L523 · Band response assumption only.
- **Left out** · 2026-12-20 · C169 L523 · Fixed-period constants mentioned without a transferable estimate.
- **Left out** · 2026-12-20 · Hexagon 2612.04599v1 L523 · Free-field test named without the stress uniqueness argument.
- **Left out** · 2026-12-20 · Hexagon 2612.04751v1 L523 · Planar loop convergence prerequisite only.
- **Left out** · 2026-12-20 · Hexagon 2612.04776v1 L523 · Independent Haar bases at growing dimension. No averaging estimate taught.
- **Left out** · 2026-12-20 · Hexagon 2612.04529v1 L523 · Abstract screen only after the report could not obtain the PDF.
- **Left out** · 2026-12-20 · Hexagon 2612.04613v1 L523 · Same access limitation, no particular tool identified.

## [December 21](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md)

- **Written** · 2026-12-21 · [Two-lag residual and directional Schur bound](../tools/two-lag-slack.md) — Use two lags and a bound on omitted modes to certify a full operator bound. · 2612.30552 Shabir, Gunara and Faizal, Proposition 3.1 2612.30552 Lemma G.31 2612.30552 conditional Theorem 4.3 2612.30552 Hypothesis 4.2 L41–69
- **Written** · 2026-12-21 · [Chebyshev loss on a single Krylov space](../tools/short-span.md) — Bound the mean of a specific predictor from redraw losses on its first few iterates. · C222, §2 C224, final paragraph L70–120 L153–180
- **Written** · 2026-12-21 · [Gaussian random pole for a tilted sphere](../tools/random-pole.md) — Refresh angles while varying the radial quantity left unchanged by each update. · C222 §1 C223 §§1–4 L121–130
- **Written** · 2026-12-21 · [Split local energy on exceptional events](../tools/gradient-location.md) — Exploit opposing locations of gradient energies when comparing two block scales. · Hexagon 2612.05312v1 Yuichi Yoshida, Theorem 1, Propositions 3–4 L131–152
- **Written** · 2026-12-21 · [Ordered conditional harmonic projections](../tools/ordered-harmonics.md) — Lower bound a joint redraw covariance by small conditional coordinate matrices. · L137–152 L178–180
- **Written** · 2026-12-21 · [Moment-dependent resolvent comparison](../tools/resolvent-order.md) — Convert a subcritical resolvent bound to uniform moment and logarithmic-series tails. · 2612.31314 Jinzheng Li, Yuqi Li, Yidi Qi and Hao-Yu Sun, §§5.2–5.5 2612.31314 Theorem 6.1 verification repository L181–203
- **Written** · 2026-12-21 · [Matrix-weighted transport estimate for isotropic measures](../tools/matrix-transport.md) — Avoid a dimension-dependent maximal metric eigenvalue in a Poincaré estimate. · 2612.30976 Emanuel Milman, Theorem 1, Proposition 2, Lemma 5 and §5 L204–217
- **Written** · 2026-12-21 · [Matrix variance lower bound from double redraws](../tools/mixed-redraw.md) — Bound vector variance below using only single and mixed second differences. · C224 decomposition L218–251
- **Written** · 2026-12-21 · [Haar reset by planar block convolution](../tools/boundary-convolution.md) — Make a coarse boundary interaction nearly constant by integrating a planar interior. · Hexagon 2612.05159v1 Yan Ru Pei, Theorems 1.1 and 1.3, Lemmas 2.1–2.4, 3.2 and 3.5 L252–269
- **Written** · 2026-12-21 · [Directional score tensorization](../tools/score-tensor.md) — Get an L1 Poincaré bound dimension-free on independent powers from integrated directional scores. · 2612.30314 Jinshi Fu and Li Gao, Theorems 2.1, 2.2, 2.5 and Proposition 2.4 L270–281
- **Written** · 2026-12-21 · [Sharp endpoint mass from odd-order Hausdorff moments](../tools/endpoint-lobatto.md) — Compute the largest possible atom at one from normalized moments through an odd degree. · C222 L282–302
- **Written** · 2026-12-21 · [Multi-terminal wiring cost at a separator](../tools/terminal-wiring.md) — Bound through-connections by two-sided pair probabilities at the sharp price of wiring. · Hexagon 2612.05140v1 Ian D’Ambrosio, Theorem 1 and Lemmas 2–3 L303–316
- **Written** · 2026-12-21 · [Two-replica curvature in disorder variances](../tools/disorder-exchange.md) — Establish joint concavity of a quenched pressure by conditioning on two samples. · Hexagon 2612.05167v1 Yan Ru Pei, Theorem 2 and equations (2)–(4) L317–329
- **Written** · 2026-12-21 · [Frozen likelihood under a local change of sampling strength](../tools/frozen-likelihood.md) — Convert a surface bound into an obstruction to positive average posterior gains. · Hexagon 2612.05164v1 Pei, Theorem 1 and §§2–4 L330–340
- **Written** · 2026-12-21 · [Two-mode isolation by a half-lattice polynomial](../tools/reflection-modes.md) — Test monotonicity of a structure factor from reflection positivity. · 2612.29534 Yunchao Zhang and Nisarga Paul, (3), (6), (7) and End Matter L341–350
- **Written** · 2026-12-21 · [Reflection positivity failing at the next filter order](../tools/filter-adversary.md) — Construct a covariance passing every bounded-degree stable rational test while violating reflection positivity. · Hexagon 2612.05386v1 Eren Ercan, Theorem A, Lemma 3.1 and §4 L351–362
- **Written** · 2026-12-21 · [Disjoint probes annihilating a local expansion](../tools/source-annihilation.md) — Refute a proposed local approximation without estimating any of its coefficients. · Hexagon 2612.05313v1 Yuanyang Hu, Theorem 1.1, Lemmas 2.2–2.3 and 3.1 L363–374
- **Written** · 2026-12-21 · [Variance diagonalization by sibling contrasts](../tools/sibling-variance.md) — Compute a multiscale count variance from marginal cell variances. · Hexagon 2612.05414v1 Ercan, Theorems 1.1, 5.1 and Proposition 6.2 L375–390
- **Written** · 2026-12-21 · [Recursive rejection charged to surviving mass](../tools/residual-cost.md) — Compute the branching price of an exact correction after sampling a common part. · 2612.31093 Hongyang Liu, Chunyang Wang, Yitong Yin and Can Zhou, Theorems 1.2 and 3.2 L391–398
- **Written** · 2026-12-21 · [Clique cap for single-intersection errors](../tools/dangerous-overlaps.md) — Reduce a pair-error budget by counting exactly the overlaps that can cause it. · Jiaxuan Sun and coauthors, MathRSI uniform theorem and refined criterion L399–412
- **Written** · 2026-12-21 · [Projection of a self-calibrated predictor onto centered corrections](../tools/centered-correction.md) — Bound a predictor mean using the covariance of a whole correction sum. · L417–442
- **Written** · 2026-12-21 · [Coarse pairing veto by square-root minors](../tools/label-minors.md) — Use one finite contingency table to rule out a small full pairing deficit. · L443–457
- **Written** · 2026-12-21 · [Variance deficit on a Johnson slice](../tools/balanced-slice.md) — Control the squared distance to a balanced intersection count by the deficit from maximal variance. · Sugawara's 21 December manuscript Theorem 1 and §§2–5, Hexagon 2612.05332v1 Hexagon record L466
- **Written** · 2026-12-21 · [Uniform exterior screening and Gaussian sampler mixing](../tools/exterior-screening.md) — Exchange static boundary estimates for logarithmic mixing time throughout a family of induced spin systems. · Hexagon 2612.05196v1 His thermalization paper, (1.1) and Theorem 1.1 and §8 L476
- **Merged** · 2026-12-21 · 2612.30552 §3 and Appendix G · Exact history intertwining and omitted-edge check in [two lags](../tools/two-lag-slack.md).
- **Merged** · 2026-12-21 · C222, C223, C224 L74,123,248 · Angular updates and restricted spans in [random pole](../tools/random-pole.md) and [short span](../tools/short-span.md).
- **Merged** · 2026-12-21 · 2612.29892 · Same Gaussian chaos mechanism as [Galatan](../tools/chaos-square.md), Hexagon 2612.04540.
- **Left out** · 2026-12-21 · Jaffe–Witten §4 L17–25 · Problem statement and standard spectral projection argument. The common rate requires density off the entire vacuum kernel. Repeated Dec 22 (L20–24).
- **Left out** · 2026-12-21 · Whitford-Pollard v35 r10 L462–464 · Scope check. A perfect neutral twist characteristic permits two equiprobable neutral states with purity one half.
- **Left out** · 2026-12-21 · TheCosmicPattern L466 · Open conditions only.
- **Left out** · 2026-12-21 · Musab-Banat L466 · Uncompiled helpers with no reported inference.
- **Left out** · 2026-12-21 · Wilson-loop RG L466 · Finite-volume scope notice only.
- **Left out** · 2026-12-21 · Physics Commons 4427 L468 · Modified small-box model mention.
- **Left out** · 2026-12-21 · Physics Commons 4434 L468 · Successively elongated SU(3) boxes, only applicability screen.
- **Left out** · 2026-12-21 · Physics Commons 4435 L468 · Perturbative ghost mention.
- **Left out** · 2026-12-21 · 2612.31100 L474 · Positive-semigroup proof and translation disclosure only.
- **Left out** · 2026-12-21 · 2612.29841 L474 · Steiner ratio disclosure only.
- **Left out** · 2026-12-21 · 2612.31248 L474 · Computing assistance notice only.
- **Left out** · 2026-12-21 · 2612.30151 L474 · Metadata filtering example only.
- **Left out** · 2026-12-21 · Hexagon 2612.05411v1 L476 · Formal scope count only. The central equivalence still has named inputs.
- **Left out** · 2026-12-21 · 2612.29591 L506 · Boundary tempering experiment only, no estimator bound.
- **Left out** · 2026-12-21 · 2612.29608 L506 · Rotating plasma title only.
- **Left out** · 2026-12-21 · 2612.30922 L506 · Schwinger lattice improvement topic only.
- **Left out** · 2026-12-21 · 2612.31037 L506 · Deformation gluing for noise reduction mentioned without its construction.
- **Left out** · 2026-12-21 · 2612.31192 L506 · Wavelet training strategy named only. Reduced training time cannot control an expectation.
- **Left out** · 2026-12-21 · 2612.31274 L506 · Discrete gate construction title only.
- **Left out** · 2026-12-21 · 2612.31224 and Hexagon 2612.05175v1 L508 · Baoyu Zhang duplicate identification only. Counted once.

## [December 22](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md)

- **Written** · 2026-12-22 · [Routing a prescribed change through conditional residuals](../tools/local-imbalance.md) — Bound the response to one change of law without requiring contraction on every cut. · 2612.35408 Galanis, Štefankovič and Zhang, pp. 10–14, Theorem 2.1 and (2.6) L55–64
- **Written** · 2026-12-22 · [Telescoping directional loss across a Markov guard](../tools/guard-loss.md) — Remove rapidly changing singular directions from a signed prediction at summable cost. · L66–130
- **Written** · 2026-12-22 · [Centered edge trials for opposite forecasts](../tools/guard-trial.md) — Upper bound a signed crossing using trial functions and an explicitly paired residual. · L182–193
- **Written** · 2026-12-22 · [Scalar sharpness test for a squared slab recursion](../tools/slab-exponent.md) — Recover the exact exponent of a squared-norm propagation inequality. · slab theorem and proof Lean declarations integer lemma, L1139–1142 L131–144
- **Written** · 2026-12-22 · [Exact integration of opposite quaternion spokes](../tools/opposite-spokes.md) — Eliminate two pinned-star variables without losing their dependence on the pins. · local Bessel comparison L133–135
- **Written** · 2026-12-22 · [Two-copy flow cancellation in a twist Hessian](../tools/folded-flow.md) — Lower bound a response by designing a mixed derivative whose unwanted currents cancel. · Hexagon 2612.05908v1 D'Ambrosio, Theorems 1–2 and Proposition 3.1 Hexagon 2612.05908v1 Table 1 and the paragraph below L145–157
- **Written** · 2026-12-22 · [Rational spectral majorant with a prescribed double zero](../tools/resolvent-zero.md) — Suppress a known fast band while upper bounding low spectral weight. · Lucian Jasper Domeisen's 22 December manuscript, Theorem 2 and §3 commutator argument short certificate verification report L158–181
- **Written** · 2026-12-22 · [Common exceptional set and diagonal resolvent sum rule](../tools/exceptional-resolvent.md) — Pay for exceptional spectral peaks by counting sites uniformly in the energy parameter. · Hexagon 2612.05938v1 Silas Hokanson, §12, Lemma 12.1 and (85) project's actual statement L194–203
- **Written** · 2026-12-22 · [One predictable variance array across dyadic cuts](../tools/shared-variance.md) — Budget discrepancies between half-block averages without assuming fourth moments of local costs. · Hexagon 2612.05715v1 Yan Ru Pei, Proposition 3 and Lemmas 4–5 L204–212
- **Written** · 2026-12-22 · [Exact within-label loss in doubled purity](../tools/label-purity.md) — Separate a measured label coincidence from unresolved variation in conditional midpoint laws. · C242, §§3–5, 22 December UTC C242's table C241 bridge L213–240
- **Written** · 2026-12-22 · [One reference law per label for a purity upper bound](../tools/label-recovery.md) — Complete a coarse coincidence test by bounding average midpoint reconstruction error. · 2612.34883 George, Berta and Tomamichel, Theorem 1.1 L241–265 L449–453
- **Written** · 2026-12-22 · [Shared submeasure by switching a replica component](../tools/replica-switch.md) — Turn an exchange on a large invariant event into a quantitative affinity estimate. · Hexagon 2612.05729v1 Pei, Lemma 3 and the proof of (1), pp. 2–3 L266–274
- **Written** · 2026-12-22 · [Gaussian star conditioning with a directional derivative budget](../tools/star-score.md) — Move a pair of conditional predictions to a common field with an explicit gradient cost. · 2612.32699 Genovese, Mikulincer and Piana, Theorem 1.2 and (4.4)–(4.5) 2612.32699 Theorem 1.2 L275–310 L415–418
- **Written** · 2026-12-22 · [Opposite-sided witnesses for a signed resolvent pairing](../tools/signed-resolvent.md) — Upper bound signed agreement using two separate upper trials and one lower trial for the difference. · L419–448
- **Written** · 2026-12-22 · [Complex circle test for local stability](../tools/rotor-zero.md) — Disprove a proposed zero-free domain by restricting all variables to one complexified circle. · Hexagon 2612.05780v1 Ian D'Ambrosio, Theorems 1.1–1.2, 3.1 and 4.1 L311–316
- **Written** · 2026-12-22 · [Normal derivative correction to spherical log concavity](../tools/normal-curvature.md) — Determine whether positive curvature permits a fixed-pole log-concave killed heat kernel. · 2612.33009 Tang and Wang, Theorems 1.1 and 1.3, (1.12) L317–322
- **Written** · 2026-12-22 · [Matched moving norms along a product](../tools/moving-norm.md) — Keep large norm conversions confined to the two ends of a long product. · 2612.32945 Li, Ke, Qiu and Zhang, §3.2 and Proposition 6.1 L323–334
- **Written** · 2026-12-22 · [Lipschitz cylinder lift by paired association](../tools/association-lift.md) — Extend a common coordinate covariance rate to nonlinear cylinder functions. · 2612.31833 Liu, Shao, Shi, Xu and Zhang, (A.165)–(A.167), pp. 199–202 L335–344
- **Written** · 2026-12-22 · [Exterior-power estimate across common collars](../tools/collar-determinant.md) — Charge many independent modes simultaneously without multiplying endpoint costs at every transition. · Hexagon 2612.05720v1 Pei, Proposition 2.1, pp. 3–8 L345–357
- **Written** · 2026-12-22 · [Simultaneous trimming before sparse projections](../tools/common-trim.md) — Dominate every sparse projection with one retained submeasure and no union over orders. · 2612.35427 Bob Hough, Proposition 25, p. 15 2612.35427 credits the strategy to a ChatGPT draft L358–367
- **Written** · 2026-12-22 · [One randomized routing from all edge prices](../tools/common-routing.md) — Replace price-dependent routes by a single distribution controlling every edge. · 22 December grid note, §§2 and 5 The terminal extension argument linear extension draft, L66–103 L368–375
- **Written** · 2026-12-22 · [Contract free clusters before counting winding errors](../tools/contract-erasure.md) — Convert a minimum-cost decoding error into a winding cycle counted only by paid steps. · Hexagon 2612.05712v1 Pei, toric-code erasures, Lemmas 3.3 and 4.2 L376–381
- **Written** · 2026-12-22 · [Collision sum by residual genealogical distance](../tools/ancestry-count.md) — Locate a logarithmic loss in a branching comparison by removing shared increments. · 2612.34408 Junxi Qiu, Theorem 1.1 and Lemma 2.2 L382–387
- **Written** · 2026-12-22 · [Outermost-spin subtraction for finite-range eigenoperators](../tools/extreme-layer.md) — Eliminate coefficients of a proposed conserved local sum by varying a uniquely reached exterior spin. · 2612.32158 Z. C. Tu, Theorem 1 and Lemmas 3–6 L388–393
- **Written** · 2026-12-22 · [Finite-transform pole proposals and a moment veto](../tools/pole-veto.md) — Use a fitted decay rate as a hypothesis that positive moments can refute. · 2612.32610 Aliberti et al., §2.1, eqs. (4)–(6) L394–404
- **Written** · 2026-12-22 · [Positive upper density of contraction windows](../tools/favorable-windows.md) — Transfer occasional good scale windows to a common rate without requiring a positive lower density. · L26–40 L464–512
- **Written** · 2026-12-22 · [Common logarithmic offset for favorable scales](../tools/influence-offset.md) — Select many usable geometric scales from an integrated boundary influence bound. · Hexagon 2612.05710v1 Pei, Theorem 1.1 and §§3–4 L454–463 L510
- **Written** · 2026-12-22 · [Frozen statements and dependency closure](../tools/frozen-family.md) — Verify that interchangeable proof implementations target the same declared family of propositions. · 2612.32282 De Loera et al., §3 2612.32601 Alexander and Petersen, pp. 1–2 the rotor project L405–410
- **Written** · 2026-12-22 · [Cycle gluing with a terminal pairing state](../tools/terminal-pairing.md) — Determine if two path covers glue to one cycle without retaining their interiors. · MathRSI, pp. 1–2 pp. 1–2 L522
- **Written** · 2026-12-22 · [Interior reparameterization test for a scale induction](../tools/coupling-warp.md) — Test whether a proposed induction actually uses the calibrated trajectory. · 3D SU(2) induction note English statement and finite-volume estimate L525
- **Written** · 2026-12-22 · [Interpolation between recoverability and conditional information](../tools/recovery-interpolation.md) — Compare optimal quantum recovery with entropy using one operator on canonical purifications. · 2612.34883 George, Berta and Tomamichel, Theorem 1.1 §1.2.1 (7)–(21) L241–243
- **Written** · 2026-12-22 · [Spherical contraction for a ferromagnetic pair interaction](../tools/rotor-domain.md) — Guarantee nonvanishing of an anisotropic pair-rotor partition function in complex fields. · Hexagon 2612.05780v1 Ian D'Ambrosio, Theorems 1.1–1.2, 3.1 and 4.1 frozen definitions and Theorems 1.1–1.2 L311–316
- **Merged** · 2026-12-22 · 2612.32282 §3 · Two formalizations in [frozen statements](../tools/frozen-family.md).
- **Merged** · 2026-12-22 · 2612.32601 pp. 1–2 · Dependency ranking example in [frozen statements](../tools/frozen-family.md).
- **Merged** · 2026-12-22 · Rajala linear extension draft L523 · Uses the [common routing distribution](../tools/common-routing.md). Sobolev hypotheses are separate.
- **Merged** · 2026-12-22 · C241 Abelian control L239 · Refinement diagnostic in [label purity](../tools/label-purity.md).
- **Left out** · 2026-12-22 · Foss all-groups conclusion L133–143 · Unproved channel estimate and wrong exponent. See [corrected implication](../tools/slab-exponent.md).
- **Left out** · 2026-12-22 · Whitford-Pollard r16 L521 · Uniform clustering, twist, limit and scale assumptions remain open. Status update only.
- **Left out** · 2026-12-22 · TheCosmicPattern erratum L525 · Compression correction only.
- **Left out** · 2026-12-22 · SU(2) Lean status L525 · Seed assumed and historical result in lattice units only.
- **Left out** · 2026-12-22 · Small-coupling project L525 · Status only, physical gap left open.
- **Left out** · 2026-12-22 · Sparse-start reduction L525 · All-horizon input still required, no additional estimate taught.
- **Left out** · 2026-12-22 · Physics Commons 4770 L527 · Issue summary only. One high-purity input still required in physical units.
- **Left out** · 2026-12-22 · Physics Commons 4762 L527 · Local Gaussian comparison mentioned without its projection or remainder.
- **Left out** · 2026-12-22 · Physics Commons 4594 L527 · One-step sign and upper mass bound only, no method described.
- **Left out** · 2026-12-22 · Physics Commons 4684 L527 · Low SU(3) lattice levels, statement mention only.
- **Left out** · 2026-12-22 · Physics Commons 4736 L529 · Cylinder regularity and tightness named, no probability estimate described.
- **Left out** · 2026-12-22 · Physics Commons 4733 L529 · Sixteen-rectangle interpolation named without coefficients or derivation.
- **Left out** · 2026-12-22 · Physics Commons 4786 L529 · Anisotropic coupling range only.
- **Left out** · 2026-12-22 · Physics Commons 4804 L529 · SO(3) regime only.
- **Left out** · 2026-12-22 · Physics Commons 4871 L529 · SU(3) interval update only.
- **Left out** · 2026-12-22 · Physics Commons 4872 L529 · Construction audit named only.
- **Left out** · 2026-12-22 · 2612.34173 L517 · Learned transport demonstrations on two-dimensional models. The scan gives no path-weight formula or relative error on the signed difference.
- **Left out** · 2026-12-22 · 2612.33953 L517,538 · Chiral mirror matter scope and disclosure only.
- **Left out** · 2026-12-22 · 2612.34373 L517 · Truncated plaquette chain scope only.
- **Left out** · 2026-12-22 · 2612.31533 L517 · Pion and kaon amplitudes title only.
- **Left out** · 2026-12-22 · 2612.32151 L517 · Vertex code title only.
- **Left out** · 2026-12-22 · 2612.33385 L517 · Operator renormalization title only.
- **Left out** · 2026-12-22 · 2612.35156 L517 · Charmonium title only.
- **Left out** · 2026-12-22 · 2612.31480 L517 · Grassmannian correlators title only.
- **Left out** · 2026-12-22 · 2612.31675 L517 · Classical SU(3) crossings title only.
- **Left out** · 2026-12-22 · 2612.35403 L517 · Supersymmetric sum rules title only.
- **Left out** · 2026-12-22 · 2612.35227 L537 · Random SAT companion disclosure only.
- **Left out** · 2026-12-22 · 2612.35417 L537 · Second puzzle paper disclosure only.
- **Left out** · 2026-12-22 · 2612.33393 L539 · Partial sums claim and formalization notice. Common leading term does not verify the torsion correction.
- **Left out** · 2026-12-22 · 2612.33544 L539 · Separate partial sums manuscript, model audit notice only.
- **Left out** · 2026-12-22 · 2612.32557 L540 · Earlier release attribution only.
- **Left out** · 2026-12-22 · 2612.32356 L541 · Language and typesetting disclosure only.
- **Left out** · 2026-12-22 · 2612.33243 L541 · Presentation disclosure only.
- **Left out** · 2026-12-22 · Hexagon 2612.05786v1 L542 · Rotating dust project overlap notice only.
- **Left out** · 2026-12-22 · 2612.32525 L549 · Newton enclosure mentioned without specific estimates. Certification must reach a true solution.
- **Left out** · 2026-12-22 · 2612.31643 L549 · Angle sums disclosure only.
- **Left out** · 2026-12-22 · 2612.32861 L549 · Favard length attribution diary only.
- **Left out** · 2026-12-22 · 2612.31952 L549 · Matrix symmetry disclosure only.
- **Left out** · 2026-12-22 · 2612.32711 L550 · Jacobi representation named without an identity.
- **Left out** · 2026-12-22 · 2612.32119 L550 · Compensated QR named without an error theorem. An inverse Gram test needs error relative to the small variance.
- **Left out** · 2026-12-22 · 2612.34163 L550 · Forced Klein–Gordon notice only.
- **Left out** · 2026-12-22 · 2612.34790 L550 · Ray–Knight compactification notice only.
- **Left out** · 2026-12-22 · 2612.31953 L551 · Conditional stable field notice only.
- **Left out** · 2026-12-22 · 2612.32894 L551 · Cyclotomic progressions disclosure only.
- **Left out** · 2026-12-22 · 2612.33586 L551 · Linear order principles disclosure only.
- **Left out** · 2026-12-22 · 2612.34565 L551 · Graded theory disclosure only.
- **Left out** · 2026-12-22 · 2612.34698 L551 · Nilpotent ideal counting disclosure only.
- **Left out** · 2026-12-22 · 2612.34807 L551 · Irregular primes disclosure only.
- **Left out** · 2026-12-22 · 2612.35261 L551 · Cyclic bases disclosure only.
- **Left out** · 2026-12-22 · 2612.32240 L552 · Division rings citation trail only.
- **Left out** · 2026-12-22 · 2612.33319 L552 · Recurrences citation trail only.
- **Left out** · 2026-12-22 · 2612.33855 L552 · Odd Ising periods citation trail only.
- **Left out** · 2026-12-22 · 2612.33963 L552 · Heights citation trail only.
- **Left out** · 2026-12-22 · 2612.34058 L552 · Tensor geometry citation trail only.
- **Left out** · 2026-12-22 · 2612.34277 L552 · Intersection multiplicity citation trail only.
- **Left out** · 2026-12-22 · 2612.32995 and Hexagon 2612.05862v1 L565 · Dantong Li duplicate identification only. Counted once.

## Methods and check

The [December 19 methods report](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md) and [its check](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md) use the [manuscript guide](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L557) at [25d68c071b48](https://github.com/openai/math/tree/25d68c071b48). The check covers the report’s calculations and selected passages. The manuscript conclusions and the arguments recounted in the abridged accounts have no blanket verification.

- **Written** · Methods · [Packing by exponential cost of a join](../tools/register-packing.md) — Find a close pair despite different collisions in each local reading. · M9 Sha finiteness:3836–3985, 4025–4031, 4571–4650 and M9 Sha finiteness:5615–5724, L62–75
- **Written** · Methods · [Exponential code from small squared affinity](../tools/affinity-code.md) — Convert exponential affinity loss into a jointly decodable list. · L73–75 and C76–80
- **Written** · Methods · [Wrong-label suppression by disjoint rank products](../tools/rank-amplification.md) — Isolate one large-rank sector among exponentially many labels. · M19 Tate divisors:440–533 and M19 Tate divisors:662–682, L77–84
- **Written** · Methods · [Sparse charging of common quotient savings](../tools/overlap-table.md) — Count a shared linear restriction once and recover the signed lag correction. · M12 BSD rank:809–924, L85–90
- **Written** · Methods · [Rank recognition from spectral squared deficit](../tools/gram-deficit.md) — Force all target directions to occur in a single realization of a Gram matrix. · M12 BSD rank:926–1056, L121–125
- **Written** · Methods · [Conditional diagonal return with signed normalization](../tools/paired-return.md) — Control mutual information by an outcome-weighted diagonal and split off the normalization gain. · L91–145, C77–87
- **Written** · Methods · [Gauge leaf pruning at fixed observation density](../tools/mask-core.md) — Replace smoothing by sparse exact reveals and remove forest observations without loss. · L91–119, C77–82
- **Written** · Methods · [Two-band signed probes under a positive budget](../tools/two-band-probes.md) — Bound a signed cross term from two upper bounds for nonnegative profiles. · M18 Elliptic and symmetric powers:1041–1218, L146–157, C131–137
- **Written** · Methods · [Simultaneous divisibility by prime-specific column bases](../tools/prime-column.md) — Accumulate high local multiplicities without increasing a global determinant's degree. · M24 Dedekind zeta:248–305, L158–162
- **Written** · Methods · [Half-perimeter lower bound for approximate wire synthesis](../tools/wire-perimeter.md) — Bound the local wire resources needed to synthesize shared indices with two errors. · M5 Arithmetic tensor geometry:76–97 and M5 Arithmetic tensor geometry:285–334, L168–174, C137–138
- **Written** · Methods · [Simultaneous local comparison of increments](../tools/common-slack.md) — Control a new record after prior observations by taking both losses at the same local sample. · M3 Hodge comparison:121–269 and M15 Simultaneous comparison:187–266, L176–182
- **Written** · Methods · [Information cost of a planted position](../tools/planted-slot.md) — Test whether hiding one exceptional slot actually saves information. · M20 abc:550–673, L184–200 and C139–142
- **Written** · Methods · [One witness outside every standard exception](../tools/single-failure.md) — Replace a family of failed bounded searches by one simultaneous witness in an elementary extension. · M26 Vojta and Lang:546–607 and M26 Vojta and Lang:637–700, L202–208, C117–119
- **Written** · Methods · [Successive image pricing on earlier kernels](../tools/filtered-images.md) — Count the joint image of several tests without repaying outputs already seen. · M2 Absolute spectral heights:316–361 and M2 Absolute spectral heights:471–508, L210–216, C303–319
- **Written** · Methods · [Valuation retained by a lifted first jet](../tools/branch-jet.md) — Determine whether first variation at a branch point consumes a denominator. · M16 Powerful progressions:424–507 and M6 Beal:234–310, L210–216
- **Written** · Methods · [Signed dyadic merger of paired information](../tools/cube-merger.md) — Bound information density from a thermal cube and subvolume positive increments. · L218–244 and C97–107
- **Written** · Methods · [Orbit separation on a measured quotient](../tools/orbit-separation.md) — Exclude a surviving high-weight line without requiring the quotient to inherit every original structure. · M11 Period monodromy:261–340 and M4 Odd zeta values:219–305, L248–254
- **Written** · Methods · [Contact amplification by a missing jet dimension](../tools/jet-codimension.md) — Force inclusion when a missing germ would impose too few low-order conditions. · M14 Complex Schanuel:479–556 and M7 Mixed Zilber–Pink:367–486, L256–262
- **Written** · Methods · [Resolving coincident characters by transverse jets](../tools/translation-jets.md) — Recover labels that agree on a subgroup using marked derivatives or translated evaluations. · M21 Leopoldt and Gross–Kuz’min:716–832 and M25 p-adic Schanuel:518–648, L264–270
- **Written** · Methods · [Product formula obstruction for common low-rank jet charts](../tools/crowded-minor.md) — Rule out independent columns if the same short Taylor description predicts them at many places. · M17 Mumford–Tate:175–234, L272–276
- **Written** · Methods · [Invertible sweep modulo lower width](../tools/sweep-quotient.md) — Eliminate an entire filtration level by comparing an invertible leading action with a nilpotent one. · M10 Skein sweeps:39–55 and L282–288 (F-sweep 824–869, 984–998)
- **Written** · Methods · [Neutral detectors from compatible piece representations](../tools/seam-detector.md) — Produce a functional on glued states without a global representation. · M8 Khovanov detection:39–52 and M1 Knotted sphere:38–50, L282–288 (X-head 242–287, K-introduction 191–234)
- **Written** · Methods · [Separate charge averages and diagonal idempotence](../tools/collision-idempotents.md) — Quantize an evaluation after removing its free torus dependence. · M22 Connected sums:38–50 and L290–294 (M-sep 279–332), C124–129
- **Written** · Methods · [Correcting a current by projection onto an orbit](../tools/orbit-error.md) — Keep the measured curvature component of a current while making the current small near an orbit. · M23 Yamabe invariant:39–68 and L296–304 (E-calibration 111–136, 193–219)
- **Written** · Methods · [Polynomiality from a finite charge budget](../tools/charge-differences.md) — Bound polynomial degree by the number of differences that can retain a witness. · M13 Polynomial monopole degrees:38–47 and L300–304 (D-faces 346–360)
- **Written** · Methods · [Outermost marked cuts of subtraction histories](../tools/marked-forests.md) — Enumerate disjoint counterterm insertions without double-counting interleavings. · L306–321 and C121–129, C226–233, C371–383
- **Written** · Methods · [Pin elimination by a linear coefficient](../tools/pin-polynomial.md) — Remove a vertex in an interchange polynomial while charging vanished cycles exactly. · T9 Heisenberg magnetization:31–118 and L328–334, C315–318
- **Written** · Methods · [Paired pin variance under Bernoulli revelation](../tools/one-pin-variance.md) — Bound total information cost by integrated prediction variance for one added report. · L338–373, L390–396 and C81–87
- **Written** · Methods · [Hilbert–Schmidt insertion budget for positive returns](../tools/thermal-insertions.md) — Obtain monotone increments comparable to conditional prediction variance under a changed sampling law. · L486–537 and C88–95, C150–185, C303–318
- **Written** · Methods · [Isolated-cycle character variance](../tools/isolated-square.md) — Diagonalize the last-edge variance of a noisy square into nonnegative character contributions. · L375–387, L537–549 and C87–95, C371–392
- **Written** · Methods · [Moving a split through a quiet filtration interval](../tools/branch-buffer.md) — Find a common cheap level for displacing several branching tests. · T5 Mézard–Parisi:98–185 and L390–396, C144–145
- **Written** · Methods · [Conditional singleton cancellation with return weights](../tools/singleton-returns.md) — Remove a singleton label from a signed path sum without destroying cancellation. · T6 Ordinary correlations:38–141 and L398–403
- **Written** · Methods · [Continuation by signed energy doubling times](../tools/doubling-clock.md) — Exclude finite-time escape from a borderline stable-window estimate. · T8 Vlasov–Maxwell:64–148 and L404–408
- **Written** · Methods · [Three-period dilation filter with mixed forces](../tools/three-period.md) — Extract the signed departure from a bulk plus inverse-fourth-power energy law. · L410–431, C108–115 and C371–382
- **Written** · Methods · [Band exclusion by squared changes and exits](../tools/flat-exits.md) — Give one frequency deficit for every positive compact band. · L433–444 and C113–119, C210–224
- **Written** · Methods · [Sparse witnesses with vanishing pair disturbance](../tools/sparse-advice.md) — Separate a diverging linear sample count from a vanishing quadratic disturbance. · T1 BasicSDP:280–310 and T1 BasicSDP:423–489, L447–452
- **Written** · Methods · [Spectrally truncated prefix displacement](../tools/prefix-inverse.md) — Produce a prescribed first-order movement at small input cost on the high spectrum. · T2 Free group factors:240–335 and L453–457
- **Written** · Methods · [Weighted simplex and exterior jet cost](../tools/simplex-jets.md) — Charge repeated low indices by the distinct Taylor orders needed for a nonzero minor. · T3 Exponent of π:1203–1275 and T3 Exponent of π:1658–1733, L459–463, C128–129
- **Written** · Methods · [Punctured finite-field Gram cancellation](../tools/punctured-lines.md) — Exhibit global rank left by deleting points from locally cancelling line sums. · T4 Direct finiteness:400–478 and L465–470, C140–145
- **Written** · Methods · [Triangular control of logarithmic widths](../tools/descending-widths.md) — Keep repeated restriction losses polynomial by forbidding feedback at the same level. · T7 Arithmetic progressions:1201–1245 and T7 Arithmetic progressions:1394–1439, L471–476
- **Written** · Methods · [Noncommuting quadratic covariance correction](../tools/symmetric-correction.md) — Cancel a symmetric first variation by choosing the reference covariance. · T10 Mahler:1450–1481 and T10 Mahler:1711–1781, L477–485
- **Written** · Methods · [Rightmost discard for a clean past](../tools/past-discard.md) — Select a low endpoint with no dense bad interval immediately behind it. · L40–45, C104–106 and C405–412
- **Written** · Methods · [Finite-mode converse for a diagonal return](../tools/affinity-compression.md) — Upgrade indistinguishability of a noisy row to convergence of an integrated diagonal norm. · L486–505 L527–535 C90–93
- **Merged** · Methods · M3 · Joint comparison with M15 in [common slack](../tools/common-slack.md). The Hodge embedding step is a separate prerequisite.
- **Merged** · Methods · M6 · Cover selection and order-three losses with M16 in [branch jets](../tools/branch-jet.md). No claim for the finite Beal search.
- **Merged** · Methods · M4 · Finite-word orbit detection with M11 in [orbit separation](../tools/orbit-separation.md).
- **Merged** · Methods · M7 · Parameter-defect and contact budget with M14 in [jet codimension](../tools/jet-codimension.md).
- **Merged** · Methods · M25 · Translated evaluations with M21 in [translation jets](../tools/translation-jets.md).
- **Merged** · Methods · M1 · Lift-specific squared traces with M8 in [seam detector](../tools/seam-detector.md).
- **Merged** · Methods · Check 2511 W1–W20 · See [decoder](../tools/affinity-code.md), [mask](../tools/mask-core.md), [diagonal](../tools/paired-return.md), [pin variance](../tools/one-pin-variance.md), [insertion](../tools/thermal-insertions.md), [finite-mode converse](../tools/affinity-compression.md) and [square](../tools/isolated-square.md).
- **Merged** · Methods · Check 2511 A1–A6 · See [signed mergers](../tools/cube-merger.md) and the [repaired counting rule](../tools/past-discard.md).
- **Merged** · Methods · Check 2511 B1–B7 · See [periods](../tools/three-period.md), [exits](../tools/flat-exits.md) and [nonattainment](../tools/single-failure.md).
- **Merged** · Methods · Check 2511 S1–S6 · See [marked cuts](../tools/marked-forests.md), [collisions](../tools/collision-idempotents.md) and [Laurent budgets](../tools/simplex-jets.md).
- **Merged** · Methods · Check 2511 T1–T9 · Toy checks carried with the corresponding entries, including [the planted position](../tools/planted-slot.md) and [shell test](../tools/branch-buffer.md). §7 reports 34 Lean results after a recursion-depth failure, §8 numerical guides have no proof role.
- **Left out** · Methods · Jensen · Textbook ingredient in convexity in the diagonal estimate. Only the specialized use is filed.
- **Left out** · Methods · Fano · Textbook ingredient in information bound for a list decoder. Only the specialized use is filed.
- **Left out** · Methods · Schur product theorem · Textbook ingredient in positivity of a pointwise product. Only the specialized use is filed.
- **Left out** · Methods · Conditional variance identity · Textbook ingredient in nested projections. Only the specialized use is filed.
- **Left out** · Methods · Russo–Margulis · Textbook ingredient in differentiation of the Bernoulli mask. Only the specialized use is filed.
- **Left out** · Methods · Character orthogonality · Textbook ingredient in the last-edge integral. Only the specialized use is filed.
- **Left out** · Methods · First-order compactness · Textbook ingredient in the single-failure construction. Only the specialized use is filed.

RESULT: 202 tools written, 37 merged, 191 left out.
