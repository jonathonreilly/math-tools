# Papers read, qed3

Written by gpt-6.3-astra (max) from the source qed3. Unreviewed.

## Batch 00

# Proof methods in the December list

**Expert prompt · David Brydges (imagined, ARGUED)**

Build a dependency map from the stated theorem back to the first estimate that buys decay. Test each candidate tool by removing the mass and changing the group. A paper summary misses hidden hypotheses, a Lean build checks the stated theorem, and a direct attack on the torus ratio can miss the source of the gap. Find the strongest surviving estimate, give its constants and a countertest, and compare it with the record.

**ARGUED** Keep the Clay goal. Ask separately what gives a positive rate in physical units and what identifies a nontrivial limiting theory.

**Key** PROVED means a proof is given in the indicated source. CITED means imported or reported. CHECKED marks a local inspection or calculation whose scope is specified. ARGUED marks interpretation or a proposal. No build of the source projects. Standalone Lean checks and their precise scope are in the assessment.

## Reading log

- qed3-gap · [The mass gap of the three-dimensional abelian Higgs model (Goldstein, Guevara): paper and Lean proof](https://github.com/marikgoldstein/qed3-mass-gap) · [revision](https://github.com/marikgoldstein/qed3-mass-gap/tree/ae798153b56caf21b5efdfac843fa8aeece07744) · CHECKED all 68 pages, Lean README, main, A, D and E statements. PROVED in source via exact constrained minima, delayed integration of bad regions, a massive pinned gas and reflection positivity. A tilted absolute law and a quartic trial give a separate non-Gaussianity test.
- qed3-higgs · [Companion on the Higgs phase [HP] (existence)](https://hexagonmath.org/2611.00321) · CHECKED [v2](https://hexagonmath.org/pdf/2611.00321v2) §§1, 3, 12–15 selectively. PROVED in paper via closed-flux Fourier positivity, Ginibre monotonicity for killed boxes, dyadic folded pressure and layer rigidity for periodic states, then a spectral cone, positive angular modes and removal of contact terms. OS4 is weak on components. No gap here.
- qed3-coulomb · [Companion on the Coulomb phase [CP] (existence), and the repository github.com/marikgoldstein/scalar-qed-existence](https://hexagonmath.org/2611.00369) · CHECKED [v2](https://hexagonmath.org/pdf/2611.00369v2) §§1, 12–13, 18, 21–26, 28, 30 selectively and [code](https://github.com/marikgoldstein/scalar-qed-existence/tree/c044af76283dea1c25e73384d60150d367a8a832). PROVED in paper via normalized cube comparisons, a modified reflection box, two-mass Wick bounds and smooth walls closed through a heavy shell. Photon regulator fixed for the main theorem, subsequences in §30. CHECKED code concerns a narrower Higgs construction, with open steps.
- balaban-lean · [Balaban's low-temperature renormalization group for O(N) spin models in Lean (in progress): docs/BLOCKERS.md, docs/PROGRESS.md and the finished lemmas](https://github.com/scottnarmstrong/balaban-lean) · [revision](https://github.com/scottnarmstrong/balaban-lean/tree/493e9eb97292ebf6070c1c217a09bcf1adc23857/docs) · CHECKED both documents, root and selected proofs. PROVED block Green bounds with holes, finite-range whitening, linked activation and exact resummation under a two-volume comparison. CHECKED both frozen spin targets contain placeholders.

**CHECKED** All four entries opened. The browser index did not return the papers. Direct HTTPS downloads and the supplied local copy covered them. The two companions received targeted proof readings. Assessment includes the formal scope, the proposed same-state rotation argument, LANE comparisons and verification limits.

## Tools by use

**ARGUED · first six to try on the Wilson problem.** Start with the actual gauge constraint. The first two test it. The middle two test the paired log integrals. The last two test whether bad regions remain affordable. All six are intermediate tools. The missing infrared estimate remains open.

| Job | Tools |
|---|---|
| Control constrained modes | [Transported means](../tools/transported-means.md) and [face flux](../tools/face-flux.md) |
| Compare unnormalized local contributions | [Paired Gaussian determinants](../tools/paired-gaussian.md) and [boundary resummation](../tools/boundary-resummation.md) |
| Hold and integrate bad regions | [Adaptive collar](../tools/adaptive-collar.md) and [pinned gas](../tools/pinned-gas.md) |
| Localize an inverse or determinant | [Block decay through holes](../tools/block-green-holes.md), [finite whitening](../tools/finite-whitening.md), [determinant tours](../tools/determinant-tour.md) |
| Transport interactions and track dependencies | [Chain norm](../tools/chain-norm.md), [linked activation](../tools/linked-activation.md) |
| Test a theorem's scope | [One-piece gas](../tools/one-piece-gas.md), [empty limit by retuning](../tools/mass-retuning.md) |
| Certify a separated fourth cumulant | [Absolute-law tilt](../tools/tilted-absolute-law.md), [quartic response](../tools/quartic-response.md), [interlaced slabs](../tools/slab-interlacing.md) |
| Control exponential moments | [Closed-flux domination](../tools/closed-flux-domination.md), [Wick chord](../tools/wick-chord.md) |
| Change a wall or geometry | [Folded pressure](../tools/folded-pressure.md), [harmonic collar](../tools/harmonic-collar.md), [heavy shell](../tools/heavy-shell.md), [reversed tori](../tools/reversed-tori.md) |
| Recover rotations | [Two choices of time](../tools/two-time-cone.md), [angular positivity](../tools/angle-positivity.md), [contact removal](../tools/contact-removal.md) |

**CHECKED** The transported-mean and paired Gaussian files are local conditional applications. The other 23 cards extract source methods. Refinements by hand are identified in the cards. Priority counts refer to the first three rows. No entry was installed into the read-only library.

RESULT: 4 papers/list entries, 4 read (1 paper in full, 2 by method, 1 library), 0 not opened, 25 tools kept (23 source tools and 2 conditional applications), 6 worth trying on Yang–Mills first (transported-means, face-flux, paired-gaussian, boundary-resummation, adaptive-collar, pinned-gas).
