---
name: Coordinate quotients from collisions of short records
does: Compress a list-colouring instance under one fixed assignment or produce a forbidden pattern on a prescribed vertex set.
use_when: An array of unrestricted inputs can be summarized by fewer outputs and equal records force coordinate equality under suitable tests.
kind: local-to-global
field: Graph algorithms
status: proved
checked: Codex checked the counting injection, selector cases and row and column parity argument by hand.
source: https://arxiv.org/pdf/2612.40639#page=12 §§4–7, especially Lemmas 7–14, pp. 7–16
found: 2026-12-26
---

## Statement

**PROVED.** For any simple \(n\)-vertex graph of diameter at most two with vertex lists in \(\{1,2,3\}\), and any \(S\) of 5184 vertices, polynomial time gives either an assignment on \(S\) with no extension or an assignment \(\sigma\) and a quotient instance of diameter at most two on at most \(\sqrt n\) vertices. The quotient is colorable exactly when \(\sigma\) extends.

The reusable count (Lemma 12) works for every **total** map \(R:V^p\to V^q\). At position \(i\) join entries appearing there in two arrays with equal records and take transitive closure. If the component counts are \(k_i\), then \(\prod_i k_i\le |V|^q\). For every position assume a fixed test forcing the colors of such joined entries to agree. Then under one test the domain collapses to at most \(|V|^{q/p}\) classes.

## Why it works

**CHECKED.** Choose one input array realizing each combination of components. Their records are distinct by construction. Selecting the best position needs a different possible test per position, never a single test valid for all.

Here is how to manufacture the tests. Write \(N(x,y)\) for a deterministically chosen common neighbor. Failure implies adjacency, including the convention that \(N(x,x)\) exists. On anchors \((e,a,b,c)\) form \(g=N(x,e)\), then take common neighbors successively with \(a,b,c\), each time using the last output, obtaining \(y_1,y_2,y_3\). Return \(w=N(g,y_3)\). Equal anchor color \(t\) forces \(w=t\) by three alternating edges. Anchors \(3,1,1,1\) send input 1 to 1 and input 2 away from 1. On failure, to exclude \(x=d\), name the other colors \(d',d''\). Anchors \(d',d,d'',d'\) force \(g,y_1,y_2,y_3\) to \(d'',d',d,d''\). At a failed step involving an anchor give it the already forced other endpoint's color instead. Final-step failure already contradicts equal colors. Three disjoint quadruples thus supply a total selector by first success or exclude every input color at some \(x\).

Make three arrays of \(m^2\) such 12-vertex blocks, \(m=12\). In each use the same unrestricted input array. Fold each row and column of selector outputs by successive \(N\) starting from its first entry. Record the \(6m\) final vertices. To test position \(j\) of a line against color \(t\), force the prefix endpoint before it to \(t\) if present. This is done by assigning a constant other color to blocks 2 through \(j-1\) and choosing the first block by parity. Give all later blocks \(t\). Equal final vertices now forbid distinct selected colors both outside \(t\), by alternating backwards along equal-length walks. A failed fold itself forbids a pattern by forcing the preceding endpoint and next selector to agree.

At the chosen cell use the \(3,1,1,1\) test, with \(t=3\) in its row and \(t=2\) in its column. This excludes the input pair 1,2. Permute colors in the other arrays to exclude the two other unequal pairs. Thus the count with \(p=m^2,q=6m\) applies. Pin \(S\) to the test. An internal edge of a class refutes it. Otherwise intersect lists within classes and keep all induced adjacencies.

## Limits

The count fails on restricted arrays. Equal endpoint **vertices** are needed. The quotient only decides the pinned instance. A failed recursion supplies a missing pattern for [two-sided enumeration](paired-prefixes.md). There can be \(n^{144}\) arrays. I did not run an implementation.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. ARGUED, failed as an exact compression of continuous Wilson data. The selector depends on a common neighbor being forced to the sole remaining color. Neither the gauge constraints nor finite coupling supply that rule.
