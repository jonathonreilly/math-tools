---
name: Counting partially closed tuple families
does: Bounds the chance of a no-singleton marking even after some coordinates have been exposed.
use_when: A global cancellation forces local repeats except on a known boundary.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by counting first occurrences and summing a geometric tail, with the boundary fixed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000035-sparse-lpn-search-to-decision/tex/preliminaries.tex#L22-L50 (Covers, with sampling convention at lines 4–8).
found: 2026-12-22
---

## Statement

**PROVED** in note 35. Fix $3\le t\le k\le n$ and $i\ge1$. Each of $i$ independent tuples is uniform on $[n]^k$, or each is uniform on ordered $k$-tuples of distinct elements. Fix $V\subset[n]$. A marking chooses at least $t$ slots in each tuple. Call it closed relative to $V$ if no symbol outside $V$ occurs in exactly one marked slot. For $B\ge |V|+ki$,
\[
 \Pr(\text{some such marking})\le \min\{1,[2^k(2B/n)^{t/2}]^i\}.
\]
In $m$ independent tuples, call a nonempty subfamily a cover if a marking gives every symbol even multiplicity. For integers $1\le j\le w$ set
\[
 z=e\,2^k(2k)^{t/2}m w^{t/2-1}/n^{t/2}.
\]
If $z\le1/2$, the chance of any cover of size between $j$ and $w$ inclusive is at most $2z^j$. This first-moment conclusion in the proof also bounds the event that the smallest cover lies in that range.

## Why it works

**CHECKED.** Expose slots in order. Mark a slot as old if its symbol has appeared before or belongs to $V$. Outside $V$, a group of $a\ge2$ marked copies contributes at least $a-1\ge a/2$ old slots. Inside $V$ they are all old. A valid marking therefore forces at least $\lceil ti/2\rceil$ old slots, without having to enumerate the markings themselves.

When $2B\le n$, even sampling without replacement within a tuple leaves conditional old probability at most $B/(n-k+1)\le2B/n$. Multiply along any fixed set of witness slots, then sum over at most $2^{ki}$ sets. For larger $B$ use probability one. With empty boundary substitute $B=ki$ and multiply by $\binom mi\le(em/i)^i$. The result is at most $z^i$, since $t/2-1\ge0$. Sum the series.

## Limits

**CHECKED.** After exposing a complementary subfamily, take $V$ to be its symbols. Any completion to a cover must be closed relative to this boundary. This conditioning is legitimate for a fixed split with independent unexposed tuples. Choosing the split by looking at the unexposed tuples requires another bound. The argument loses parity information, and the estimate becomes vacuous for a large boundary.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for bare plaquettes.** A nontrivial representation appearing only once on a Haar link integrates to zero. But the six faces of a fixed elementary cube already use each boundary link twice, deterministically. The conditional probability of an old link need not be small when the volume grows. This rules out treating the incidence pattern as independent uniform tuples.
- **Random hypergraph cores (2026-12-22) · ARGUED, untested.** Use a fixed exposed core as $V$ to exclude small disjoint additions in the sparse regime. A core revealed by adaptive peeling needs a conditional sampling argument.
