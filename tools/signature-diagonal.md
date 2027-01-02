---
name: Matching odd cycles through countable signature tests
does: Synchronizes two directed odd cycles under row-dependent exclusions or yields a shattering obstruction.
use_when: Permitted edge pairs vary from row to row and simultaneous deletion of all exclusions is too costly.
kind: construction
field: Infinitary graph theory
status: proved
checked: Codex checked cylinder positivity and the palette minimality argument by hand.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/diagonal.pdf pp. 1–7, Theorems 1 and 8, Corollary 9 and Proposition 10
found: 2026-12-26
---

## Statement

**PROVED** Let \(A,B\) be oriented simple graphs whose underlying chromatic numbers are uncountable. A diagonal is a pair of simple odd cycles of equal length with the same forward/backward word in cyclic order. If every \(e\in E(A)\) forbids a set \(D_e\subseteq E(B)\) forming a countably colourable graph, arbitrarily long diagonals avoid \(D_e\) at each **corresponding** pair. A finite colouring of \(E(A)\times E(B)\) with only countably many distinct rows has arbitrarily long monochromatic diagonals. Without that row bound, failure above a length threshold implies two colours and an infinite sequence of distinct rows such that every initial binary pattern in those colours is realized on an uncountably chromatic graph of columns.

## Why it works

**PROVED** Lemma 6 builds a countable tree of word extensions of weights \(+1,-1\) in \(A\). At each position retain finitely many possible edges. Every suffix of length \(m>0\) has two branches disjoint except at the root, and closures with \( (m-1)^2+1\) different positive odd weights. The construction extends the branches in turn by a fixed prefix followed by a new segment, then completes every other branch with that segment. Fresh finite exclusions suffice.

**CHECKED** For countably many types take the compact product \(K\) of their finite palettes. Call \(X\times C\) negligible if \(C\) is a finite-coordinate cylinder and no edge inside \(X\subset V(B)\) has signature in \(C\). A countable cover of the whole product by these rectangles would at each vertex give a finite subcover of \(K\). One record recurs on an uncountably chromatic set, contradicting any internal edge. For a permitted-only signature the same obstruction follows from countable colourability of every finite union of forbidden rows.

**PROVED** Choose a shortest reachable suffix still escaping such covers. A least-origin argument forces its existence since a proper rank cannot decrease weakly along both opposite weight extensions. Its internal vertices have negligible occurrence fibres by minimality. Freeze finite records and use [path representatives](path-representatives.md) to find two disjoint interiors joined by an allowed closing word.

**CHECKED** For shattering, minimize a palette over uncountably chromatic subgraphs so each row has only a countably colourable graph outside it. A singleton contradicts avoidance. On any still uncountably chromatic column graph, rows with countably colourable occurrences of a chosen palette colour are countably colourable or the palette shrinks. Avoid finitely many such exceptions at each binary split.

## Limits

This controls the diagonal, not the whole edge product. I did not verify every tree-extension and stability detail. Infinite shattering is a possible obstruction.

## Tried on

- Erdős 62 (2026-12-26) — PROVED application to bounded extension tests. ARGUED one could seek a finite VC dimension bound on failure rows. Stop at explicit arbitrarily long binary patterns.
- Yang–Mills (2026-12-26) — ARGUED no use. Uncountable chromatic extraction gives no density or uniform norm estimate.
