---
name: Stopping a labelled sieve at the first product crossing
does: Bounds the discrepancy of any bounded score of rare labelled events by short intersections and a first-crossing tail.
use_when: The number of complete records is huge and several candidates can fail on the same residue.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex inspected the tree and approximation lemmas and checked the finite expansion and threshold arithmetic. No uniform analytic error theorem or archive replay checked.
source: https://doi.org/10.5281/zenodo.25648746 pp. 1–2 and Standalone.lean, PairBound.Law.tree, approximate, uniform and https://doi.org/10.5281/zenodo.25648385 pp. 1–2, signed comparison
found: 2026-12-26
---

## Statement

**PROVED** sieve mechanism. **CHECKED** finite version. Each of finitely many distinct primes reports either no hit or one label in a finite set. For probability laws \(P,Q\) on records put \(P[S]\) for the probability that every specified prime in a partial assignment \(S\) reports its specified nonempty label, ignoring all other primes. Write \(d(S)\) for the product of its primes, \(T\ge1\), and let \(\partial T\) consist of assignments with \(d(S)>T\) but \(d(S)/p\le T\) for every prime in \(S\). For any score \(|f|\le1\),
\[
 |P f-Q f|\le
 \sum_{d(S)\le T}2^{|S|}|P[S]-Q[S]|+
 \sum_{S\in\partial T}2^{|S|}(P[S]+Q[S]).
\]
No independence is required in this inequality.

## Why it works

**CHECKED.** Process primes in descending order. Replace the score by its value with this coordinate empty plus the sum over labels of the corresponding hit indicator times the difference from that empty value. Each difference at most doubles the remaining norm. Stop on the first product exceeding \(T\). The last added prime is smallest, so removing any prime restores the budget. Each stopped term is supported on its partial assignment. Continuing to the end below threshold leaves a constant mixed difference. This proves the bound without summing over completions.

**PROVED** application in the tuple paper. A prime reports \(n\bmod p^2\) only if it hits a shift. For one assignment the Chinese remainder theorem gives a single class modulo \(d(S)^2\), hence interval-count error at most one. Take \(T=R^{286k},Y=R^{423k},X=R^{709k}\) with \(R>1,k\ge1\). If a stopped product exceeds \(Y\), each factor exceeds \(R^{137k}\). Four factors would leave at least three with product above \(T\) after deletion. With three, the smallest has square at most \(T\) and the other pair has product at most \(T\). The difficult estimate therefore involves at most triples.

## Limits

The displayed bound alone need not save anything. The paper also controls label multiplicity and the spill above \(Y\). Its \(423/709+\epsilon\) absolute exponent requires shifts \(h\ge0,\ h^M\le X,\ |H|\le D\lfloor\log_2 X\rfloor^\gamma\) for some \(M>0,\gamma>1\) chosen with \(\epsilon\), interval in \([1,X]\) starting above all shifts, and large \(X\) depending also on \(D\). This is not the unrestricted-shift exponent.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Order bad-block events by a multiplicative cost. Compare two tori only for observable records with a proved common encoding. Estimate first-crossing probability including the \(2^{|S|}\) factor. The [swap-minors](swap-minors.md) calculation supplies such a bounded score through the two-copy contrast and prices its missing variance. If the crossing cost scales with the total number of ultraviolet blocks, stop.
- **PROVED · Erdős problem 11 (2026-12-26), worked for transfer only.** The companion paper keeps the common residue at each prime. It does not bound the original exceptions below its transfer error.
