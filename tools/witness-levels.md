---
name: Termination by discreteness only at witness times
does: Count exceptional events using a finite set of marked values even when intermediate values have unbounded denominators.
use_when: An infinite supply of possible witnesses is stratified by a finite list of thresholds and higher strata eventually persist.
kind: counting
field: Generalized canonical flips
status: proved
checked: CHECKED by Codex for the strict threshold, repeated-use count and order of elimination.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-canonical-flips-on-compact-Kahler-fourfolds-October-6-2026/build/build/sections/04-low-places.tex#L117-L149 (§4, low places) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-canonical-flips-on-compact-Kahler-fourfolds-October-6-2026/build/build/sections/05-witnesses.tex#L100-L224 (§5, surface witnesses) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-canonical-flips-on-compact-Kahler-fourfolds-October-6-2026/build/build/sections/07-termination.tex#L20-L144 (§7, coefficient induction)
found: 2026-12-26
---

## Statement

**PROVED (abstracted count).** For a sequence of moves, fix levels \(b_1>\cdots>b_s>0\) and append \(0\). Distinguish source and target events at each level. Assign each potential witness \(E\) a nondecreasing real value \(a_i(E)\) at state \(i\). For a fixed positive integer \(m\), assume the following on any tail beginning at \(N\) without higher-level source events.

- A target event at \(b\) on move \(i\) has a witness with \(a_i(E)<a_{i+1}(E)\le2-b\) and \(a_{i+1}(E)\in(1,2]\cap m^{-1}\mathbb Z\).
- Outside a finite set \(F_N\), every \(E\) with \(a_N(E)<2\) has a center labeled by some \(d>0\) with \(a_N(E)\ge2-d\). Until and including any move with no intervening or current source event at \(d\), this center persists and cannot witness a target event.

There are at most \(m|F_N|\) moves with a target event at \(b\). If, after removing these, a nonnegative integer rank at \(b\) never increases and drops on each source event at \(b\), both event types eventually cease at every level. If every move has an event, the sequence is finite.

## Why it works

**CHECKED.** A witness outside \(F_N\) would force \(2-d\le a_N<2-b\), hence \(d>b\). Persistence then excludes its use. Each witness inside the set reaches a strictly larger marked value at each use. There are at most \(m\). Eliminate targets before invoking the source rank, then restart on a new tail. This order also works when zero is the sole level.

**PROVED.** For a flipped surface blow up its smooth generic point in the target. Its log discrepancy is two minus the boundary multiplicities weighted by coefficients and minus the effective nef-trace defect. A common denominator for the boundary and the fixed nef divisor suffices locally there. Strict increase from a generalized canonical source gives \(>1\). Low places off the finite set start on smooth single-boundary surfaces. A center meeting the common isomorphism open keeps doing so until hit on the source. After targets disappear the surface-class rank on the relevant boundary components drops at source events. At zero use the ambient rank.

## Limits

**CHECKED.** Allowing equality in the strict comparison would admit \(d=b\) and indefinite reuse. No global length bound follows without controlling the new \(F_N\) and ranks. I did not reprove the singularity, negativity or cycle-comparison inputs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No current use. A fixed list of representations does not make repeated crossings strictly increase a discrete value, and a list growing with the cutoff would defeat this bound.
- **ARGUED · Termination of flips (2026-12-26).** In higher dimension first try a target center outside the smooth locus. Without a bounded index there, the marked-value test is open.
