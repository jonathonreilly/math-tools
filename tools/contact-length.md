---
name: "Charge the span of a small crossing to nearby large clusters"
does: "A two-cluster pair estimate controls the length-weighted incidence of short edges capable of carrying a long sparse crossing."
use_when: "The first moment of all short edge lengths is too large but most short blocks contain a dense part of a large cluster."
kind: bound
field: "Long-range percolation"
status: proved
checked: "CHECKED by Codex. Derived a finite insertion bound and reconstructed the deterministic covering estimate. The source’s two-ghost inequality is imported."
source: "https://hexagonmath.org/2612.07431v1 §3, dusty blocks, contacts between large clusters and Case 5"
found: 2026-12-28
---

## Statement

**PROVED** in §3, with constants isolated here. In a finite integer interval \(Y\) tiled by blocks of \(D\) sites, put independent Poisson edge counts of means \(K_{|x-y|}\ge0\) on unordered pairs. Let \(0<\zeta<1/4,\ \zeta D\ge2,\ M_0>0\). A contact \(y\) lies in a cluster of size at least \(M_0\) and its block contains at least \(2\zeta D\) points of a different cluster of size at least \(M_0\). Write \(s(y)\) for total length of edges of length at most \(D\) incident there, with multiplicity. Let \(P\) be the expected number of **unordered** pairs at distances in \([\zeta D/2,2D]\) belonging to different clusters both of size at least \(M_0/2\). Then
\[
 \mathbb E\sum_{y\ {\rm contact}}s(y)
 \le {16P\over\zeta D}\sum_{d\le D}dK_d .
\]

## Why it works

**CHECKED.** Call \(z\) eligible if at least \(\zeta D/2\) of the pairs counted before expectation are incident on it. The expected eligible count is at most \(4P/(\zeta D)\). The Poisson identity \(\mathbb E[N f(N)]=K\mathbb E f(N+1)\) shifts the contact test to the graph after insertion. If \(y\) becomes or remains a contact then either \(y\) or its new neighbor already had a cluster of size \(M_0/2\) or more. The other dense cluster was untouched. Its \(2\zeta D\) sites are within \(2D\) of that endpoint. At most \(\zeta D+1\) are too close. Hence an endpoint was eligible. For each length, summing over oriented incidences costs at most four times the eligible count.

**CHECKED, how to spend it.** Suppose blocks lacking a cluster of size \(M_0\) with at least \(2\zeta D\) sites there cover length \(b\). For a cluster \(T\) of size \(M_0\le |T|<M'\), suppose its short edges cover real length \(\ell\) inside \(Y\). Discard the deficient blocks and the blocks with at least \(2\zeta D\) sites of \(T\), each with its two neighbors. This loses at most \(3b+3M'/(2\zeta)\). Every surviving covered point lies on a short edge whose endpoints are contacts. Thus the contact length on \(T\) is at least \(\ell-3b-3M'/(2\zeta)\). If this is at least \(a>0\), all such clusters together contain at most \(M'/a\) times the total contact length in sites.

## Limits

**PROVED.** The source pays for \(P\) by its [two-ghost inequality](aggregate-contacts.md) in §2 and bounds the probability of too many deficient blocks separately. The gain comes from a factor in the pair estimate cancelling the short-edge first moment. The displayed finite lemma needs no infinite-cluster hypothesis. It has no useful implication when the discarded length exceeds the span.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. The insertion changes at most two clusters and leaves the rival intact. Adding a nonabelian plaquette can alter the allowed labels around its whole boundary. Test that locality requirement before seeking a surface analogue.
