---
name: Completing bounded fibers by rotating residual capacities
does: Pads unequal alphabets to exact constant fibers with a pointwise bound on acceptance through a dummy label.
use_when: Parallel constraints are allowed and a completeness labeling must survive every completed occurrence.
kind: construction
field: Projection games
status: proved
checked: Codex checked the pointwise and weighted bounds and replaced enumeration by cyclic rotations
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §8.3–8.4, completing fibers and removing weights
found: 2026-12-26
---

## Statement

**PROVED** for fiber size two. In a finite weighted projection game with nonempty legal alphabets, each edge sends left answers to right answers with fibers of size at most two. Embed the alphabets into $[2q]$ and $[q]$, using the same embedding at each occurrence of a vertex. Require $q\ge R_{\max}$ and $N_{\min}=2q-L_{\max}>0$, where maxima refer to legal alphabet sizes. Split each edge mass equally among all completions on its illegal left answers to exact fibers of size two. Perfect completeness is preserved and the new optimum is at most the old optimum plus $2/N_{\min}$.

**CHECKED** variant. For any positive integer fiber size $d$ with original fibers at most $d$, replace $2q$ by $dq$ and use just $N=dq-|L|$ equally weighted parallel occurrences per edge. The error is at most $d/(dq-L_{\max})$ under the analogous size conditions.

## Why it works

**CHECKED.** Make a word of length $N$ containing each right answer $b$ exactly $d-|\pi^{-1}(b)|$ times, counting zero preimages for new answers. Assign its cyclic rotations, with multiplicity, to a fixed ordering of the illegal left answers. Each occurrence is exact and each illegal position sees $b$ with frequency at most $d/N$. Legal-left acceptance requires a legal right answer. Replacing all illegal vertex choices by any legal defaults keeps all legal successes, bounding that contribution by the old value. The uniform enumeration in the paper has the same marginals.

**PROVED** for $m$ positive weighted occurrences of mass $w_i$ summing to one, choose an integer $K>0$, take $\lfloor Kw_i\rfloor$ copies and distribute the remainder over distinct entries, one per entry. This keeps only original support and adds at most $m/K$ error to value.

## Limits

Parallel occurrences must be indistinguishable to a strategy given its endpoint question. Revealing the rotation permits perfect dummy prediction. No conversion to a simple graph or a bijective constraint follows from this argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use identified. Uniform edge capacities have no clear counterpart for the Wilson weight.
