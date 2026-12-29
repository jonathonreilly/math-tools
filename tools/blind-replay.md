---
name: Two blind replays of an adaptive computation
does: Decomposes almost all accepting runs into disjoint intersections of two replay tests that each miss many positions.
use_when: The sets of untouched coordinates depend on the input and a fixed partition costs too much.
kind: counting
field: Branching programs
status: proved
checked: CHECKED by Codex for sampling accuracy, transcript uniqueness and stability under missed-coordinate flips.
source: https://hexagonmath.org/2612.07634v1 §§2–4, pp. 3–5
found: 2026-12-28
---

## Statement

**PROVED.** A deterministic layered reader has width at most \(2^B\), makes \(kn\) single-bit reads, and may adapt its addresses. Four length-\(n\) words share the position indices. Other reads are allowed. Take positive integers \(k,B\), \(D=2^{k+4},\ r=D^4,\ B\ge r,\ L=n/D\), assuming \(L\) and \(kn/r\) integral. Under the uniform input law one may discard mass at most \(2^{-4B}\). The retained accepting inputs have a disjoint description as intersections \(R_\sigma\cap S_\sigma\) indexed by records of at most \(D^7B\) bits. Each successful test individually misses at least \(L\) positions in all four words. It selects \(L\) such positions unchanged, along with that test's answer, by arbitrary flips there. The two sets may differ.

## Why it works

**CHECKED.** Split a run into \(r\) equal intervals. Color intervals by fair independent bits. The expected number of positions missed by either specified color is at least \(n2^{-k}=16L\) by convexity of \(2^{-a}\) in the number of visiting intervals. Variance is at most \(r(kn/r)^2\le L^2\) by bounded differences. Some coloring misses at least \(8L\) on both sides.

Use a common sample of \(D^2B\) positions with replacement. Record each interval's visited sample slots and its boundary states. Select the first coloring missing at least \(4DB\) sample slots per side, with fixed fallback. For each coloring and side, the probability of sample error above \(3DB\) is at most \(2e^{-18B}\) by Hoeffding. A union bound over \(2^{r+1}\) choices and averaging fix a sample meeting the allowed discard budget. On accurate runs the selected coloring misses at least \(L\) actual positions per side.

Each side replays only its intervals from the claimed states, verifying marks, endpoints, initial state, acceptance and actual missed count. Joint success reconstructs the run by induction. The record length is \((r+1)B+rD^2B\). A first changed read cannot occur on the chosen missed coordinates.

## Limits

**CHECKED.** A rectangle in fixed coordinate blocks is not guaranteed. The subsequent cancellation in §4 needs another argument to remove both tests. Its Lean formalization was not replayed. The constants are large even at a single read per position on average.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No current use. An adaptive exploration of defects would need low description cost relative to its missed sites and a bound on conditioned samples. For time–space lower bounds this isolates a reusable part of the reader argument.
