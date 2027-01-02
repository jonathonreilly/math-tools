---
name: Counting low transposition modes by partial permutation data
does: Bound a heat trace and every kernel entry by injecting each spectral band into a space of short image lists.
use_when: An interchange comparison supplies energy control but multiplying a gap estimate by the full state count fails.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: CHECKED by Codex · checked the subset induction, shell endpoints and heat-kernel conversion from the proof outline
source: https://hexagonmath.org/2612.09611v1 · Worldline Cycles, regular-representation dimension lemma preceding the seam comparison
found: 2026-12-29
---

## Statement

PROVED (paper gives an outline). For \(N\ge2\) let \(Q=\sum_{i,j=1}^N(I-T_{ij})\) on \(\mathbb R[S_N]\), with \(T_{ij}\) right multiplication by a transposition. For integer \(k\ge0\),
\[
 \dim 1_{[0,N(k+1)/8]}(Q)\le N^{2k}.
\]
If \(q=N^2e^{-sN/8}\le1/2\), then \(\mathrm{Tr}\,e^{-sQ}-1\le2q\) and every entry is at most \((1+2q)/N!\).

## Why it works

CHECKED. Sum a function over all permutations carrying one ordered \(k\)-tuple to another. The kernel is invariant and has no nonzero vector fixed by all permutations of any \(N-k\) letters, by the coset averages. On \(m\) letters, if the largest fixed subset attainable by any nonzero vector in an invariant space has size at most \(r\), energy is at least \(m\min((m-1)/2,m-r)\).

To see this, in the invariant bottom eigenspace choose a vector with maximal fixed subset of size \(d\). Averaging over that subset plus any outsider kills it. For \(m\le2d\), coset representatives consisting of the identity and swaps with that outsider give crossing cost \(2(d+1)(m-d)\). For \(m>2d\), restrict this whole eigenspace to each deletion and induct with bound \(d\). Each swap occurs \(m-2\) times, giving \(m(m-1)/2\). The singleton case costs zero. For \(k<N\) take \(r=N-k-1\), giving at least \(N(k+1)/4\) if the kernel is nonzero. Hence injectivity below the stated threshold. For \(k\ge N\) use total dimension. Sum the bands \((Nk/8,N(k+1)/8]\) for \(k\ge1\) and use constant diagonal and positivity of the exponential.

## Limits

The named-particle comparison in the paper needs separate routing, sector estimates and time long enough to beat \(2\log N\). I did not verify these or the formal archive. A gap by itself cannot replace the dimension bounds.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Worth testing on all four rectangular transfer spectra. Start with a row having uniform vacuum overlap, then resolve winding sectors. [The four-box test](../coverage/2026-12-27.md) gives the required decay on the joint kernels. CHECKED · Unweighted [short polynomial rows](wilson-probe-degree.md) already fail the vacuum test. Contractible rows alone miss entire center sectors. The [finite truncation](electric-trace-cutoff.md) controls the discarded tail. The retained spectrum is open.
