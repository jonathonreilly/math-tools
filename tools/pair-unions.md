---
name: Pair sampling after weighted degree pruning
does: Cover sets containing many hyperedges at exponentially small containment cost.
use_when: Many witnesses can overlap and an ordinary union bound pays for every witness.
kind: counting
field: Extremal combinatorics
status: proved
checked: Author of this entry checked the extension count, diagonal indices and exponent balance by hand.
source: §2 covering lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Talagrands-discrete-convexity-conjecture-September-23-2026/build/source/sections/01_covering.tex#L13-L185
found: 2026-12-22
---

## Statement

**PROVED.** Let \(X\) be finite, \(0<\rho<1\), \(64\le h\) and \(1\le r\le h\) integers, \(\mathcal H\subseteq\binom Xr\), \(|\mathcal H|\rho^r\le 2^{h+1}\). There exists \(\mathcal G\subseteq 2^X\) with \(\sum_{I\in\mathcal G}\rho^{|I|}\le3\cdot2^{-h}\) such that every set containing at least \(m=2^{12h}\) members of \(\mathcal H\) contains some \(I\in\mathcal G\).

## Why it works

**PROVED.** Take as generators all \(I\) of size at most \(r\) with \(d(I)=\rho^{r-|I|}\#\{e\supseteq I\}>T=2^{4h}\), then remove all edges containing them. Their cost is bounded by \(2^r|\mathcal H|\rho^r/T\). For any previous union \(B\), grouping remaining edges by \(e\cap B\) bounds \(\sum_e\rho^{|e\setminus B|}\) by \(T\sum_{i\le r}\binom{|B|}i\).

Independently select each ordered edge pair with probability \(\pi=2^{-8h}\), entering its union. Finally enter the whole union of each ordered tuple of \(m\) distinct surviving edges for which no internal pair was chosen. This guarantees coverage for every outcome.

**CHECKED.** The pair cost in expectation is at most \(\pi|\mathcal H|\rho^r2^rT\le2^{1-2h}\). The \(m^2\) independent indices include loops, even if different pairs produce identical generators. Extending prefixes of size at most \(rm\) gives residual cost at most \([T(1+rm)^r]^m2^{-\pi m^2}\). Since \(4h+13rh+1\le 2^{4h}=\pi m\), this is at most \(2^{-m}\). The first stage costs at most \(2^{1-2h}\) too. Averaging suffices.

## Limits

**ARGUED.** Sampling once per distinct union breaks the survival estimate. The threshold is enormous. Turning cost into a probability bound only requires upper bounds \(\Pr(I\subseteq B)\le\rho^{|I|}\) on the chosen generators. Such bounds are separate input.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Untested. On a coarse lattice count simultaneous bad patches. First test overlapping patches on one common boundary for the stated containment bound. This can remove a tail only if fewer than \(m\) patches are already harmless.
