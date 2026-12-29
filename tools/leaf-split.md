---
name: Encoding a tree set by splitting a terminal into leaves
does: Bounds consecutive general-position counts by charging one tree edge per enlargement.
use_when: A selection can be maximal under single additions but one endpoint can be replaced by two.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex checked recovery including the ambiguous four-leaf image. No small-tree exhaustion checked.
source: https://doi.org/10.5281/zenodo.25648820 §6, counting lemma, p. 7
found: 2026-12-26
---

## Statement

**PROVED.** In a finite tree with \(n\) vertices and \(d\ge5\) leaves let \(a_k\) count \(k\)-vertex subsets with no member on the path between two others. Then \(a_k\le(n-1)a_{k+1}\) for \(0\le k<d\). The generating polynomial has degree \(d\) and all zeros have modulus at most \(n-1\).

## Why it works

**CHECKED.** For \(3\le k<d\), at each selected \(v\) cut its sole edge toward all other selections. The component on its side contains a leaf and these components are disjoint. If a leaf is uncovered, add it and record its pendant edge. Otherwise some component covers two leaves. Replace its \(v\) by two such leaves, recording the internal cut edge. Old directions are preserved, and new leaves cannot be between two others. Fix a tie order throughout.

An internal record identifies the side containing exactly two selected leaves and no other selections. If both qualify then \(k=3\). The unchanged leaves have singleton outward components, so their side had just two leaves by coverage. The replaced side has \(d-2>2\). Restore its cut endpoint. Thus images with the edge label are injective. For \(k=2\) split branches at a vertex into three nonempty groups of total size \(n-1\). One choice per group gives at least \(n-3\) triples, enough since \(n\ge6\). Lower ranks are immediate. The disjoint components give the degree bound, attained by all leaves. Eneström–Kakeya applies.

## Limits

Four leaves break this decoder. Dropping the recorded edge also destroys injectivity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** Periodic loops have no disjoint outward components. A single cycle already removes the decoding datum.
