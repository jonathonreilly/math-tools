---
name: Synchronizing cycle boxes by countably many finite witnesses
does: Makes prescribed odd cycle lengths work uniformly over all finite product colourings.
use_when: Compactness gives witnesses for each finite request but their thresholds might depend on the colouring.
kind: local-to-global
field: Infinitary Ramsey theory
status: proved
checked: Codex checked the order of compactness and thinning and the length adjustment.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/cycle-boxes.pdf pp. 1–3, Theorems 1 and 5, pp. 5–6, Lemma 8 and Theorem 9
found: 2026-12-26
---

## Statement

**PROVED** Given \(d,q\ge1\) and simple graphs \(G_1,\dots,G_d\) of uncountable chromatic number there is \(L\) such that for **every** choice of odd lengths \(\ell_j\ge L\) and **every** \(q\)-colouring of \(\prod V(G_j)\) there are cycles of those lengths with monochromatic full Cartesian product of vertex sets. The cycles need not be induced. For fixed such lengths finite subgraphs of the hosts already suffice.

## Why it works

**CHECKED** Suppose counterexamples \(c_n\) have all lengths at least \(2n+3\). Induct on \(d\), starting with the empty product. For each finite number of colours and each sufficiently late \(n\), finitely many first-\((d-1)\)-coordinate boxes suffice by compactness of the space of colourings, since each successful box is a cylinder. Their union over these parameters uses only countably many points \(A\).

Compactness again gives a colouring \(b\) of the last vertex set such that for every finite subset \(F\) and every lower bound on \(n\), some later first box \(S\subset A\) has \(c_n(x,y)=b(y)\) on \(S\times F\). Indeed use the vector of colours on \(F\), combining finitely many demands by union and maximum. Keep an uncountably chromatic \(b\)-class, then a breadth-first tree level of finite depth \(m\) with this property. For each endpoint take its path for \(F\) and require \(n\ge m\). One countable record \((n,S)\) recurs on an uncountably chromatic subset of the level.

**PROVED** Take a biclique of side \(\ell_d(n)\) there (CITED half-graph theorem). Between two opposite vertices use the tree route of even length \(2\le e\le2m\) and the biclique path of odd length \(\ell_d(n)-e\). This uses only recorded vertices and contradicts failure. Apply finite subcover once more for fixed lengths.

## Limits

No effective length bound. The compactness step alone never selects one index for all columns. The oriented variant in §5 uses a required word and its sign reversal inside one longer word. I did not check all stability applications.

## Tried on

- Erdős 62 (2026-12-26) — PROVED obstruction to assigning each tuple a list of only two of three colours. Match equal odd cycles in a box of constant missing colour.
- Yang–Mills (2026-12-26) — ARGUED no quantitative use. The witness index is uncontrolled and the proof requires an uncountably chromatic fibre.
