# Reading checkpoint, 2026-12-22

## Scope and state

**CHECKED.** The eight TSV rows represent eleven works. Six were read. ETH and the four lattice works were catalogued only under the cryptanalysis restriction. The survey was read throughout. Its 38 families are accounted for in [coverage](../../../coverage/anthropic.md). The two supplied LANE references and the empty library index were inspected without changes. No external paper build, publication or repository change.

The deliverables are in the parent folder, with the three-slice test separate from the reading register. The next decision for the mathematics is whether physical-scale Wilson bridges admit localized transport changes with a uniform variance gain. The test, its counterexamples, and conditional implications do not supply that estimate.

## Primary material

SHA-256 of the input and downloaded sources, relative to the task folder.

- papers.tsv b232810ff5373a9096355e33f1a0e724089f4af763d920bece5000fa2e72db72
- work/survey/source.html · 2610.17090v1 · f208c9bc283f3568788ee7da601a6f213ad82395402f1ea047953452a4be41f8
- work/zeta/source.html · 2608.13637v2 · dbd0db965205a2c6024f86ef5812df2d1542e7d127f591d233734965410e20b7
- work/apsp/source.html · 2610.06783v1 · 33193ea062b0859c40e2c87b4c066f51c247f797b9c8f623e7b64c4d6f11348c
- work/vp/source.pdf · manuscript · 882f5eefb1e067cc8c99ddfe660c10d1d67f9fcee7b69364bd0bab06c0c1f97c

Git blob identifiers of material read in memory. The cards link to the files. The branch links can change.

- FLT PROOF-PATH.md · 5a5d69b8f946ddc7587e300632cf924d6bf3373c
- FLT FinalCheck.lean · 3ffbd60b8f9736f5569e4dd4774701a114d18266
- FLT verification/comparator/Challenge.lean · 9c75f2e2afec1fb6544c73d12592f1a4710f2cfc
- ISP paper.tex · f38332bbbb8824f48afba362b784ec708e7b7aa2
- ISP DEVIATIONS.md · b629dee3c278f52c2508430ea84495a3c7e9ce76
- 107 paper.tex · 4492e66c707b9329f763c46e7cc113ff21d2edc0
- 157 sections/03-distributions.tex · e1078d63fdcbcde436a021b5345534b66a66ca36
- 221 sections/decorrelation.tex · 453c0d45f4d34ecbd3012c2ab4d4de217cc8b8ea
- 248 sections/finite-proof.tex · f98b14a0528dfa8af2a934b00b5f6d72bee58c67
- 263 sections/05-observations.tex · e4c496934e296940fd1b98ddf7c044dfd02342d8
- 265 sections/02-initial.tex · 3357f424853b6e21599d9bb0b476ac939c2dfc86
- 268 bootstrap.tex · 88fa5eac56ad58f410b81ac8dcb0195dc0b49869
- 325 main.tex · 2ace452c83a9ceb994a87ae9009441706d90a961

## Verification and failed routes

- The arXiv article reader is [article.py](../../../work/anthropic/b00/article.py). PDF extraction used PyMuPDF with visual checks on pages 23 and 40. The initial May path for the Clay PDF failed. The [June publication path](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) supplied the statement.
- Lean 4.33.1 ran locally with -j1 -M 640, using Init. The initial tactic attempt failed in lean-first.log. The resource reporting utility also lacked permission for a clock query. A heavier import exceeded the Lean allocation cap and the attempted rational decision failed in lean-field.log. The smaller proof passed in lean-init.log.
- The plain Lean executable name was unavailable in lean-alternatives.log. The installed versioned binary passed in lean-moves-1.log and lean-angle-1.log. In the sequence proof two natural-number coercion attempts failed in lean-moments-1.log and lean-moments-2.log. The accepted lean-moments-3.log uses repeated addition. Only the four successful logs apply to the final sources.
- The [finite check](finite-swaps.py) ran under isolated Python with exact rational arithmetic. Output records the commutator multiplicities and 59 positive pivots. This computation was not verified by Lean.
- **CHECKED** final [read-only audit](../../../work/anthropic/b00/validate.py), output. All 46 cards passed the library reader and YAML parsing. The register contains all 38 survey families in order. The audit found 156 resolving local links before this closing note, five matching digests and 20 axiom reports for the final Lean files. There is no repository test suite in the task folder.
- Reading and file checks are complete within the stated scope. Five excluded works remain unopened. No assertion of a Wilson estimate, independent full proof replay or publication priority.
