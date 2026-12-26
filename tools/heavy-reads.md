---
name: Disjoint reads for sparse high multiplicities
does: Encode a real list with logarithmic overhead for simultaneous disjoint recovery of a batch with few heavily repeated positions.
use_when: Request multiplicities have a long sparse tail and a separate copy for each read is too expensive.
kind: construction
field: Combinatorics and online algorithms
status: proved
checked: Codex checked the Hall union bound and the disjointness of affine-line reads.
source: https://arxiv.org/pdf/2612.40597#page=13 Lemma 5.2, pp. 13–14
found: 2026-12-26
---

## Statement

**PROVED.** For \(m\ge1\) real entries and an integer \(t\ge2\), a fixed list of \(O(m\log(2t))\) real entries can answer any simultaneous batch by pairwise disjoint signed sums. Each original position may be requested at most \(t\) times and at most \(m/t^{12}\) positions may be requested more than \(C\log(2t)\) times, for an absolute constant \(C\). Positions in the encoding can be reused in a later batch.

## Why it works

Store the ordinary copies for light positions separately. If \(m<t^{12}\) this suffices. Otherwise make three independent random partitions by permuting into \(u=\lceil m/t^2\rceil\) blocks of size at most \(t^2\). **CHECKED.** A Hall violation on \(a\le m/t^{12}\) positions puts all their incidences in at most \(a\) named blocks. A union bound is
\[
 {m\choose a}{3u\choose a}(at^2/m)^{3a}
 \le (6e^2 at^4/m)^a .
\]
Sampling without replacement only improves the probability. Sum over \(a\) for large \(t\), and use literal copies for bounded \(t\).

Match each heavy position to a distinct containing block. In each block place the entries on distinct points of the affine plane over the field of order the least power of two at least \(t\). Pad by zeros, store all point values and line sums, \(O(t^2)\) per block. Through the requested point take \(t\) different lines. Subtract all other points of each line from that line's sum. Only the center could be shared, and it is never read. Different blocks have independent storage.

## Limits

This is an existence proof of a universal partition family. It does not give a fast deterministic search for one. Signed recovery is essential to the line construction. Worst-case read length grows with \(t\). The use of these batches across deletion scales was not fully audited.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. Disjoint *stored* sums still depend on common original variables, so this cannot create the independence needed for a Wilson path estimate. ARGUED, failed as a decoupling argument.
